// 跳转页面入口函数
@Builder
export function StartBuilder() {
  Start();
}

@Component
struct Start {
  // 控制跳转的对象
  pathStack: NavPathStack = new NavPathStack();
  private timerId: number = -1

  // 过3s后自动跳转到布局页，方法：计时3s
  aboutToAppear(): void { //生命周期
    this.timerId = setTimeout(() => {
      this.enterLayout()
    }, 3000) //以毫秒为单位
  }

  aboutToDisappear(): void {
    this.cancelTimer()
  }

  private cancelTimer(): void {
    if (this.timerId !== -1) {
      clearTimeout(this.timerId)
      this.timerId = -1
    }
  }

  private enterLayout(): void {
    if (this.timerId === -1) {
      return
    }
    this.cancelTimer()
    this.pathStack.replacePathByName('Layout', null, false)
  }

  build() {
    NavDestination() {
      Stack({ alignContent: Alignment.TopEnd }) {
        Image($r('app.media.ad'))
          .width('100%')
          .height('100%')
          .expandSafeArea([SafeAreaType.SYSTEM], [SafeAreaEdge.TOP, SafeAreaEdge.BOTTOM])
        Button('跳过')
          .backgroundColor(Color.Gray)
          .margin(15)
          .onClick(() => {
            this.enterLayout()
          })
      }
    }
    .onReady((context: NavDestinationContext) => {
      this.pathStack = context.pathStack;
    })
  }
}