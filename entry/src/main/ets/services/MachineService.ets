// src/main/ets/services/MachineService.ets
import http from '@ohos.net.http';
import { BusinessError } from '@ohos.base';
import { Result, Machine } from '../model/MachineModel';

export async function getMachineList(): Promise<Machine[] | null> {
  const request = http.createHttp();
  try {
    // 替换为你的电脑IP
    const response = await request.request('http://192.168.16.1:8080/mach', {
      method: http.RequestMethod.GET,
      header: { 'Content-Type': 'application/json' },
      connectTimeout: 10000,
      readTimeout: 10000
    });

    if (response.responseCode === 200) {
      // 显式声明解析类型，避免unknown
      const rawData: string = response.result as string;
      const result: Result<Machine[]> = JSON.parse(rawData);
      return result.code === 1 ? result.data : null;
    }
    return null;
  } catch (error) {
    console.error('请求失败：', (error as BusinessError).message);
    return null;
  } finally {
    request.destroy();
  }
}