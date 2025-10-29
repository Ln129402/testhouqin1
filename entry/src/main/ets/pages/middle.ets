import { AppStorageV2 } from "@kit.ArkUI";

// 定义功能项接口
interface FunctionItem {
  icon: Resource;
  name: string;
}

@Component
export struct Middle {

  pathStack : NavPathStack = AppStorageV2.connect(NavPathStack,'navStack',()=> new NavPathStack())!

  // 轮播图数据
  private swiperList: string[] = [
    "http://yjy-teach-oss.oss-cn-beijing.aliyuncs.com/HeimaCloudMusic/banner1.png",
    "http://yjy-teach-oss.oss-cn-beijing.aliyuncs.com/HeimaCloudMusic/banner2.png",
    "http://yjy-teach-oss.oss-cn-beijing.aliyuncs.com/HeimaCloudMusic/banner3.png",
    "http://yjy-teach-oss.oss-cn-beijing.aliyuncs.com/HeimaCloudMusic/banner4.png",
    "http://yjy-teach-oss.oss-cn-beijing.aliyuncs.com/HeimaCloudMusic/banner5.png"
  ]

  build() {
    Column() {
      // 顶部标题栏
      Row() {
        Image($r('app.media.dashboard'))
          .height(24)
          .width(24)
          .margin({ left: 16 })

        Text('工作台')
          .fontSize(17)
          .fontWeight(FontWeight.Medium)
          .layoutWeight(1)
          .textAlign(TextAlign.Center)

        Blank()
          .width(24)
          .margin({ right: 16 })
      }
      .width('100%')
      .height(44)
      .alignItems(VerticalAlign.Center)

      Scroll() {
        Column() {
          // 轮播图区域 - 使用固定宽高比适配所有屏幕
          Column() {
            Swiper() {
              ForEach(this.swiperList, (item: string) => {
                Image(item)
                  .width('100%')
                  .aspectRatio(3.2)
                  .borderRadius(8)
                  .objectFit(ImageFit.Cover)
              })
            }
            .autoPlay(true)
            .indicator(true)
            .margin({ left: 16, right: 16, top: 12, bottom: 12 })
            .aspectRatio(3.2)
          }
          .width('100%')
          .backgroundColor(Color.White)

          // 常用功能区域 - 4个功能项
          this.BuildCommonFunctionsSection()

          // 固定资产区域 - 1个功能项
          this.BuildFixedAssetsSection()

          // 维修管理区域 - 2个功能项
          this.BuildMaintenanceSection()

          // 环境安保区域 - 3个功能项
          this.BuildSecuritySection()
        }
        .padding({ bottom: 16 })
        .backgroundColor('rgb(247, 248, 249)')
      }
      .layoutWeight(1)
    }
    .width('100%')
    .height('100%')
  }

  // 构建常用功能区域 - 4列完全对齐
  @Builder BuildCommonFunctionsSection() {
    Column() {
      // 标题
      Row() {
        Image($r('app.media.label'))
          .width(20)
          .height(20)
        Text('常用功能')
          .fontSize(16)
          .fontWeight(FontWeight.Medium)
          .margin({ left: 8 })
      }
      .width('100%')
      .height(24)
      .alignItems(VerticalAlign.Center)
      .margin({ top: 34, left: 16, bottom: 18 })

      // 4列网格 - 完全手动构建确保对齐
      Row() {
        // 第1列 - 考勤
        this.BuildFunctionItemComponent($r('app.media.kaoqin'), '考勤','kaoqing')

        // 第2列 - 排班
        this.BuildFunctionItemComponent($r('app.media.paiban'), '排班','paiban')

        // 第3列 - OA审批
        this.BuildFunctionItemComponent($r('app.media.OAshengpi'), 'OA审批','OAshenpi')

        // 第4列 - 日程
        this.BuildFunctionItemComponent($r('app.media.kaoqin'), '日程','richeng')
      }
      .width('100%')
      .height(90)
      .padding({ left: 16, right: 16 })
      .justifyContent(FlexAlign.SpaceBetween)
    }
    .width('100%')
    .backgroundColor(Color.White)
    .margin({ bottom: 8 })
    .alignItems(HorizontalAlign.Start)
  }

  // 构建固定资产区域
  @Builder BuildFixedAssetsSection() {
    Column() {
      // 标题
      Row() {
        Image($r('app.media.label'))
          .width(20)
          .height(20)
        Text('固定资产')
          .fontSize(16)
          .fontWeight(FontWeight.Medium)
          .margin({ left: 8 })
      }
      .width('100%')
      .height(24)
      .alignItems(VerticalAlign.Center)
      .margin({ top: 18, left: 16, bottom: 18 })

      // 4列网格 - 设备档案在第1列
      Row() {
        // 第1列 - 设备档案
        this.BuildFunctionItemComponent($r('app.media.shebeidangan'), '设备档案','EquipmentArchives')

        // 第2列 - 空白
        this.BuildEmptyColumn()

        // 第3列 - 空白
        this.BuildEmptyColumn()

        // 第4列 - 空白
        this.BuildEmptyColumn()
      }
      .width('100%')
      .height(90)
      .padding({ left: 16, right: 16 })
      .justifyContent(FlexAlign.SpaceBetween)
    }
    .width('100%')
    .backgroundColor(Color.White)
    .margin({ bottom: 8 })
    .alignItems(HorizontalAlign.Start)
  }

  // 构建维修管理区域
  @Builder BuildMaintenanceSection() {
    Column() {
      // 标题
      Row() {
        Image($r('app.media.label'))
          .width(20)
          .height(20)
        Text('维修管理')
          .fontSize(16)
          .fontWeight(FontWeight.Medium)
          .margin({ left: 8 })
      }
      .width('100%')
      .height(24)
      .alignItems(VerticalAlign.Center)
      .margin({ top: 18, left: 16, bottom: 18 })

      // 4列网格 - 我要报修和报修派单在第1、2列
      Row() {
        // 第1列 - 我要报修
        this.BuildFunctionItemComponent($r('app.media.woyaobaoxiu'), '我要报修','woyaobaoxiu')

        // 第2列 - 报修派单
        this.BuildFunctionItemComponent($r('app.media.weixiupaidan'), '报修派单','weixiupaidan')

        // 第3列 - 空白
        this.BuildEmptyColumn()

        // 第4列 - 空白
        this.BuildEmptyColumn()
      }
      .width('100%')
      .height(90)
      .padding({ left: 16, right: 16 })
      .justifyContent(FlexAlign.SpaceBetween)
    }
    .width('100%')
    .backgroundColor(Color.White)
    .margin({ bottom: 8 })
    .alignItems(HorizontalAlign.Start)
  }

  // 构建环境安保区域
  @Builder BuildSecuritySection() {
    Column() {
      // 标题
      Row() {
        Image($r('app.media.label'))
          .width(20)
          .height(20)
        Text('环境安保')
          .fontSize(16)
          .fontWeight(FontWeight.Medium)
          .margin({ left: 8 })
      }
      .width('100%')
      .height(24)
      .alignItems(VerticalAlign.Center)
      .margin({ top: 18, left: 16, bottom: 18 })

      // 4列网格 - 找保洁、保洁巡检、保安巡检在第1、2、3列
      Row() {
        // 第1列 - 找保洁
        this.BuildFunctionItemComponent($r('app.media.zhaobaojie'), '找保洁','zhaobaojie')

        // 第2列 - 保洁巡检
        this.BuildFunctionItemComponent($r('app.media.baojiexunjian'), '保洁巡检','baojiexunjian')

        // 第3列 - 保安巡检
        this.BuildFunctionItemComponent($r('app.media.baoanxunjian'), '保安巡检','baoanxunjian')

        // 第4列 - 空白
        this.BuildEmptyColumn()
      }
      .width('100%')
      .height(90)
      .padding({ left: 16, right: 16 })
      .justifyContent(FlexAlign.SpaceBetween)
    }
    .width('100%')
    .backgroundColor(Color.White)
    .margin({ bottom: 8 })
    .alignItems(HorizontalAlign.Start)
  }

  // 构建功能项组件
  @Builder BuildFunctionItemComponent(icon: Resource, name: string ,url: string) {
    Column() {
      Image(icon)
        .width(50)
        .height(50)
        .margin({ bottom: 8 })
      Text(name)
        .fontSize(12)
        .maxLines(1)
        .textOverflow({ overflow: TextOverflow.Ellipsis })
        .width('100%')
        .textAlign(TextAlign.Center)
        .margin({ bottom: 16 })
    }
    .width('23%')
    .height(90)
    .alignItems(HorizontalAlign.Center)
    .justifyContent(FlexAlign.Center)
    .onClick(()=>{
      this.pathStack.pushPathByName(url,null,false)
    })
  }

  // 构建空白列
  @Builder BuildEmptyColumn() {
    Column() {
      // 空白内容
    }
    .width('23%')
    .height(90)
  }
}