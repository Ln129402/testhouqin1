import { AppStorageV2 } from '@kit.ArkUI';

@Entry
@Component
struct Index
{
  // pathStack : NavPathStack = new NavPathStack();
  pathStack : NavPathStack = AppStorageV2.connect(NavPathStack,'navStack',()=> new NavPathStack())!

  build() {
    Navigation(this.pathStack){
    }.onAppear(() => {
      this.pathStack.pushPathByName("Layout", null, false);
    })
    //隐藏导航条,不会把自己放到控制跳转的对象里面 -> 返回的时候不会返回到这个导航页
    .hideNavBar(true)
  }
}