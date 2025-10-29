// export interface machineType {
//   deviceCode: string;
//   deviceName: string;
//   deviceType: string;
//   deviceModel: string;
//   scrapDate: string;
//   status: number;
// }

// src/main/ets/model/MachineModel.ets
/** 机器数据模型（对应后端 Machine 类） */
export interface Machine {
  id?: number; // 主键（自增，可选）
  deviceCode: string; // 设备编号
  deviceName: string; // 设备名称
  deviceType: string; // 设备类型
  deviceModel: string; // 设备型号
  scrapDate: string; // 报废日期
  status: number; // 状态（0/1/2）
}

/** 后端统一返回结果模型（对应后端 Result 类） */
export interface Result<T> {
  code: number; // 1成功，0失败
  msg: string; // 提示信息
  data: T; // 数据（这里为 Machine 数组）
}

