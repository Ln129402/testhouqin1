import { Machine } from "../model/MachineModel"
import { getMachineList } from "../services/MachineService"

interface TabClass {
  text: string
}

@Builder
export function EquipmentArchivesBuilder() {
  EquipmentArchives()
}

@Builder function DeviceInfoCard(item: Machine) {
  Column() {
    // 顶部编号和二维码行 - 高度44
    Row() {
      Text(item.deviceCode)
        .fontSize(16)
        .fontColor('#000000')
        .margin({ left: 16 })
        .align(Alignment.Start)

      Blank()
        .layoutWeight(1)

      Image($r('app.media.ewcode'))
        .width(24)
        .height(24)
        .margin({ right: 16 })
    }
    .width('100%')
    .height(44)
    .alignItems(VerticalAlign.Center)
    .backgroundColor('#ECF3FF') // 使用纯色背景替代渐变

    // 设备信息区域
    Column({ space: 12 }) {
      // 设备名称
      Row() {
        Text('设备名称')
          .fontSize(16)
          .fontColor('#424242')
          .margin({ left: 16 })

        Blank()
          .layoutWeight(1)

        Text(item.deviceName)
          .fontSize(16)
          .fontColor('#424242')
          .margin({ right: 16 })
      }
      .width('100%')
      .height(20)

      // 设备类型
      Row() {
        Text('设备类型')
          .fontSize(16)
          .fontColor('#424242')
          .margin({ left: 16 })

        Blank()
          .layoutWeight(1)

        Text(item.deviceType)
          .fontSize(16)
          .fontColor('#424242')
          .margin({ right: 16 })
      }
      .width('100%')
      .height(20)

      // 设备型号
      Row() {
        Text('设备型号')
          .fontSize(16)
          .fontColor('#424242')
          .margin({ left: 16 })

        Blank()
          .layoutWeight(1)

        Text(item.deviceModel)
          .fontSize(16)
          .fontColor('#424242')
          .margin({ right: 16 })
      }
      .width('100%')
      .height(20)

      // 报废日期
      Row() {
        Text('报废日期')
          .fontSize(16)
          .fontColor('#424242')
          .margin({ left: 16 })

        Blank()
          .layoutWeight(1)

        Text(item.scrapDate)
          .fontSize(16)
          .fontColor('#424242')
          .margin({ right: 16 })
      }
      .width('100%')
      .height(20)

      // 状态
      Row() {
        Text('状态')
          .fontSize(16)
          .fontColor('#424242')
          .margin({ left: 16 })

        Blank()
          .layoutWeight(1)

        // 根据状态显示
        if (item.status === 0)
        {
          Row()
          {
            Text('正常')
              .fontSize(16)
              .fontColor('#4088FF')
          }
          .width(50)
          .height(22)
          .backgroundColor('#F0F6FF')
          .border({
            width: 1,           // 边框宽度
            color: '#4088FF',   // 边框颜色
            radius: 4           // 边框圆角
          })
          .margin({ right: 16 })
          .justifyContent(FlexAlign.Center)
        }
        else if(item.status === 1)
        {
          Row()
          {
            Text('维修中')
              .fontSize(16)
              .fontColor('#FF9900')
          }
          .width(50)
          .height(22)
          .backgroundColor('#FFF1DC')
          .border({
            width: 1,           // 边框宽度
            color: '#FF9900',   // 边框颜色
            radius: 4           // 边框圆角
          })
          .margin({ right: 16 })
          .justifyContent(FlexAlign.Center)
        }
        else
        {
          Row()
          {
            Text('报废')
              .fontSize(16)
              .fontColor('#FF6560')
          }
          .width(50)
          .height(22)
          .backgroundColor('#FFEEED')
          .border({
            width: 1,           // 边框宽度
            color: '#FF6560',   // 边框颜色
            radius: 4           // 边框圆角
          })
          .margin({ right: 16 })
          .justifyContent(FlexAlign.Center)
        }
      }
      .width('100%')
      .height(20)
    }
    .width('100%')
    .padding({ top: 16, bottom: 16 })
    .backgroundColor('#FFFFFF')
    .alignItems(HorizontalAlign.Center)
  }
  .width('100%')
  .backgroundColor('#FFFFFF')
  .borderRadius(8)
  .shadow({ radius: 4, color: '#1A000000', offsetX: 0, offsetY: 2 })
}

@ComponentV2
struct EquipmentArchives
{

  // machines:Machine[] = [
  //   {
  //     deviceCode: 'GDZC2025060100001',
  //     deviceName: '发电机',
  //     deviceType: '电器设备',
  //     deviceModel: 'XX-02-NH1',
  //     scrapDate: '2035-01-01',
  //     status: 0
  //   },
  //   {
  //     deviceCode: 'GDZC2025060100002',
  //     deviceName: '发电机',
  //     deviceType: '电器设备',
  //     deviceModel: 'XX-02-NH1',
  //     scrapDate: '2035-01-01',
  //     status: 1
  //   },
  //   {
  //     deviceCode: 'GDZC2025060100003',
  //     deviceName: '发电机',
  //     deviceType: '电器设备',
  //     deviceModel: 'XX-02-NH1',
  //     scrapDate: '2035-01-01',
  //     status: 2
  //   },
  //   {
  //     deviceCode: 'GDZC2025060100004',
  //     deviceName: '发电机',
  //     deviceType: '电器设备',
  //     deviceModel: 'XX-02-NH1',
  //     scrapDate: '2035-01-01',
  //     status: 0
  //   },
  //   {
  //     deviceCode: 'GDZC2025060100005',
  //     deviceName: '发电机',
  //     deviceType: '电器设备',
  //     deviceModel: 'XX-02-NH1',
  //     scrapDate: '2035-01-01',
  //     status: 0
  //   }
  // ]

  @Local private machines: Machine[] = [];

  async aboutToAppear() {
    // 组件创建时加载数据
    await this.loadMachines()
  }

  /** 加载机器数据 */
  private async loadMachines(): Promise<void> {
    const data = await getMachineList();
    this.machines = data ?? [];
  }


  @Local currentIndex: number = 0
  //控制跳转的对象
  pathStack: NavPathStack = new NavPathStack();
  tabData: TabClass[] = [
    {text: '全部'},
    {text: '正常'},
    {text: '维修中'},
    {text: '报废'}
  ]

  @Builder tabBuilder(item:TabClass,index:number)
  {
    Column()//space:内容两组件之间有这个距离的间距
    {
      Text(item.text)
        .fontSize(16)
        .fontColor(this.currentIndex === index?'rgb(64, 136, 255)':'#63AAAA')
        .margin({top:8,bottom:6})
      Row()
        .backgroundColor(this.currentIndex === index?'rgb(64, 136, 255)':Color.White)
        .width(32)
        .height(2)
    }
    .height(36)
  }



  @Builder searchinput()
  {
    Column()
    {
      Row()
      {
        Image($r('app.media.ic_search'))
          .width(16)
          .height(16) // 添加高度确保图标完整显示
          .fillColor('rgb(153,153,153)')

        TextInput({placeholder:'请输入设备名称/设备称号'})
          .placeholderColor('rgb(153,153,153)')
          .fontColor('#333333') // 改为深色字体，确保可见性
          .backgroundColor(Color.Transparent) // 关键：设置透明背景
          .layoutWeight(1)
          .margin({left: 8}) // 添加左边距
          .padding({left: 8, right: 8}) // 添加左右内边距
          .height(40) // 设置明确的高度
      }
      .width('100%')
      .borderRadius(20) // 使用 borderRadius 替代 border
      .backgroundColor('rgb(243,244,245)')
      .padding({left: 16, top: 8, bottom: 8}) // 调整内边距
    }
    .width('100%')
    .height(56)
    .padding({left:16,right:16,bottom: 16})
    .margin({bottom:16})
    .backgroundColor(Color.White)
  }


  build() {
    NavDestination()
    {
      Column()
      {
        // 顶部标题栏
        Row() {
          Image($r('app.media.dashboard'))
            .height(24)
            .width(24)
            .margin({ left: 16 })
            .onClick(() => {
              // 返回上一页
              this.pathStack.pop();
            })

          Text('设备档案')
            .fontSize(17)
            .fontWeight(FontWeight.Medium)
            .layoutWeight(1)
            .textAlign(TextAlign.Center)

          Image($r('app.media.shaixuan'))
            .width(24)
            .height(24)
            .margin({ right: 16 })
        }
        .width('100%')
        .height(44)
        .alignItems(VerticalAlign.Center)

        // Tabs 组件放在标题栏下面
        Tabs({barPosition : BarPosition.Start})
        {
          ForEach(this.tabData,(item:TabClass,index:number)=>{
            TabContent()
            {
              Column()
              {
                Column()
                {
                  this.searchinput();
                  List() {
                    ForEach(index==0?this.machines:this.machines.filter(item => item.status === index-1), (item: Machine, index: number) => {
                      ListItem() {
                        DeviceInfoCard(item)
                      }
                      .margin({left:16,right:16,bottom:12})
                    })

                    // 添加一个足够大的空白区域，确保列表可以滚动到底部
                    ListItem() {
                      Column()
                        .height(76) // 增加空白区域高度
                        .width('100%')
                        .backgroundColor('rgb(247,248,249)') // 与背景色一致
                    }
                    .margin({left:16,right:16})
                  }
                  .width('100%')
                  .scrollBar(BarState.Off)

                }
                .width('100%')
                .height('100%')
                .backgroundColor('rgb(247,248,249)')
                .expandSafeArea([SafeAreaType.SYSTEM], [SafeAreaEdge.TOP, SafeAreaEdge.BOTTOM])
              }
              .width('100%')
              .height('100%')
              .backgroundColor(Color.White)
            }
            .tabBar(this.tabBuilder(item,index)) //自定义导航栏 -> @Builder
            .backgroundColor(Color.White)
          })
        }
        .backgroundColor(Color.White)
        .layoutWeight(1) // 占据剩余空间
        //菜单被点击时候执行
        .onChange((index:number)=>{
          this.currentIndex = index
        })
      }
      .width('100%')
      .height('100%')
      .backgroundColor(Color.White)
    }
    .onReady((context: NavDestinationContext) => {
      this.pathStack = context.pathStack
    })
    .hideTitleBar(true)  // 隐藏标题栏
  }


}





























