// src/main/ets/pages/MachinePage.ets
import { getMachineList } from '../services/MachineService';
import { Machine } from '../model/MachineModel';

@Entry
@ComponentV2
struct MachinePage {
  @Local private machines: Machine[] = [];
  @Local private message: string = '点击加载数据';

  async aboutToAppear() {
    // 组件创建时加载数据
    await this.loadMachines()
  }

  /** 加载机器数据 */
  private async loadMachines(): Promise<void> {
    this.message = '加载中...';
    const data = await getMachineList();
    this.machines = data ?? [];
    this.message = data ? `共加载 ${data.length} 条数据` : '加载失败';
  }

  /** 状态文本转换 */
  private getStatusText(status: number): string {
    const statusMap: Record<number, string> = { 0: '正常', 1: '维修中', 2: '已报废' };
    return statusMap[status] || '未知';
  }

  build() {
    Column() {
      // 标题
      Text('机器列表')
        .fontSize(20)
        .fontWeight(FontWeight.Bold)
        .margin(10)

      // 加载按钮
      Button('加载数据')
        .onClick(async (): Promise<void> => {
          await this.loadMachines();
        })
        .padding({ left: 20, right: 20 })
        .margin({ bottom: 10 })

      // 状态提示
      Text(this.message)
        .fontSize(14)
        .fontColor('#666')
        .margin({ bottom: 10 })

      // 列表区域
      Scroll() {
        Column() {
          ForEach(
            this.machines,
            (machine: Machine) => this.renderMachineItem(machine),
            (machine: Machine) => machine.deviceCode
          )
        }
        .width('100%')
      }
      .flexGrow(1)
    }
    .width('100%')
    .height('100%')
    .padding(10)
  }

  @Builder
  private renderMachineItem(machine: Machine) {
    Column() {
      Text(`编号：${machine.deviceCode}`).fontSize(15)
      Text(`名称：${machine.deviceName} | 类型：${machine.deviceType}`).fontSize(14)
      Text(`型号：${machine.deviceModel} | 报废日期：${machine.scrapDate}`).fontSize(14)
      Text(`状态：${this.getStatusText(machine.status)}`).fontSize(14)
    }
    .padding(10)
    .width('100%')
  }
}