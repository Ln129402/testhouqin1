import { Middle } from "./middle";

interface TabClass {
  text: string
  icon: ResourceStr
}

// 跳转页面入口函数
@Builder
export function LayoutBuilder() {
  Layout();
}

@ComponentV2
struct Layout {
  @Local currentIndex: number = 0
  //控制跳转的对象
  pathStack: NavPathStack = new NavPathStack();
  tabData: TabClass[] = [
    {text: '消息', icon: $r('app.media.ic_msg')},
    {text: '工作台', icon: $r('app.media.ic_zhon')},
    {text: '我的', icon: $r('app.media.ic_mine')}
  ]

  @Builder tabBuilder(item:TabClass,index:number)
  {
    Column({space :3} )//space:内容两组件之间有这个距离的间距
    {
      Image(item.icon)
        .width(24)
        .fillColor(this.currentIndex === index?'rgb(64, 136, 255)':'#63AAAA')
        .margin({top:8})
      Text(item.text)
        .fontSize(10)
        .fontColor(this.currentIndex === index?'rgb(64, 136, 255)':'#63AAAA')
        .margin({bottom:9})
    }
    .height(56)
  }

  build() {
    NavDestination()
    {
      Tabs({barPosition : BarPosition.End})
      {
        ForEach(this.tabData,(item:TabClass,index:number)=>{
          TabContent()
          {
            if(this.currentIndex === 0)
            {
              Text('msg')
            }
            else if(this.currentIndex === 1)
            {
              Middle()
            }
            else if(this.currentIndex === 2)
            {
              Text('mine')
            }
          }
          .tabBar(this.tabBuilder(item,index)) //自定义导航栏 -> @Builder
          .backgroundColor(Color.White)
          .expandSafeArea([SafeAreaType.SYSTEM],[SafeAreaEdge.TOP,SafeAreaEdge.BOTTOM])
        })
      }
      .backgroundColor(Color.White)
      //菜单被点击时候执行
      .onChange((index:number)=>{
        this.currentIndex = index
      })
      .expandSafeArea([SafeAreaType.SYSTEM],[SafeAreaEdge.TOP,SafeAreaEdge.BOTTOM])
    }
    // .title('布局页')
    .onReady((context: NavDestinationContext) => {
      this.pathStack = context.pathStack;
    })
  }
}