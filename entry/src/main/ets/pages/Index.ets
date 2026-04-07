import { hilog } from '@kit.PerformanceAnalysisKit';
import testNapi from 'libentry.so';
import { fileIo, ReadOptions } from '@kit.CoreFileKit';
import { resourceManager } from '@kit.LocalizationKit';
import { BusinessError, zlib } from '@kit.BasicServicesKit';
import { common } from '@kit.AbilityKit';

const DOMAIN = 0x0000;

@Entry
@Component
struct Index {
  @State message: string = 'Hello World';
  context = this.getUIContext().getHostContext() as common.UIAbilityContext;

  aboutToAppear(): void {
    try {
      let srcPath = this.context.resourceDir + '/rime/';
      console.log(`destPath:${srcPath}`)
      let destPath = this.context.filesDir + '/rime/';
      console.log(`destPath:${destPath}`)
      // 判断文件夹是否存在
      if (!fileIo.accessSync(destPath)) {
        fileIo.mkdirSync(destPath);
      }
      fileIo.mkdirSync(this.context.filesDir+'/rime/user_data')
      fileIo.mkdirSync(this.context.filesDir+'/rime/staging')
      fileIo.mkdirSync(this.context.filesDir+'/rime/prebuilt_data')
      fileIo.mkdirSync(this.context.filesDir+'/rime/log')
      fileIo.mkdirSync(this.context.filesDir+'/rime/build')
     fileIo.copyDirSync(srcPath, destPath, 0);
    } catch (error) {
      let err: BusinessError = error as BusinessError;
      console.error(`copy directory failed with error message: ${JSON.stringify(err)}`);
    }

    this.message = 'Welcome';
     hilog.info(DOMAIN, 'testTag', 'Test NAPI 2 + 3 = %{public}d', testNapi.add(2, 3));
  }

  build() {
    Row() {
      Column() {

        // 方案一：rawfile目录下的文件夹直接复制到resfile目录下（resfile/apps），然后再复制到沙箱。
        Button('复制resFile目录下文件夹到沙箱目录')
          .height(100)
          .width('50%')
          .onClick(() => {
            try {
              let srcPath = this.context.resourceDir + '/rime/';
              console.log(`destPath:${srcPath}`)
              let destPath = this.context.filesDir + '/rime/';
              console.log(`destPath:${destPath}`)
              // 判断文件夹是否存在
              if (!fileIo.accessSync(destPath)) {
                fileIo.mkdirSync(destPath);
              }
              fileIo.mkdirSync(this.context.filesDir+'/rime/user_data')
              fileIo.mkdirSync(this.context.filesDir+'/rime/staging')
              fileIo.copyDirSync(srcPath, destPath, 0);
            } catch (error) {
              let err: BusinessError = error as BusinessError;
              console.error(`copy directory failed with error message: ${JSON.stringify(err)}`);
            }
          });
        Text(this.message)
          .fontSize($r('app.float.page_text_font_size'))
          .fontWeight(FontWeight.Bold)
          .onClick(() => {
            this.message = 'Welcome';
            hilog.info(DOMAIN, 'testTag', 'Test NAPI 2 + 3 = %{public}d', testNapi.add(2, 3));
          })
      }
      .width('100%')
    }
    .height('100%')
  }
}
