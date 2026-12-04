import { AppearanceState, appAppearance } from '../../components/AppearanceState';
import { bundleManager, common } from '@kit.AbilityKit';
// 粘贴板只服务于「交流群」长按复制群链接，该入口已关闭；恢复入口时一同取消注释。
// import { pasteboard } from '@kit.BasicServicesKit';
import { connection, Connection } from '../../client/Connection';
import { DestinationTitle } from '../../components/DestinationTitle';
import { ScrollDestination } from '../../components/ScrollDestination';
import { ListRow } from '../../components/ListRow';
import { CARD_RADIUS, PAGE_GUTTER } from '../../components/Theme';

// 「源代码」「交流群」已关闭（fork 自用，不引导去上游仓库和上游 Telegram 群）；恢复入口时取消注释。
// const SOURCE_URL = 'https://github.com/VOD-Studio/ArkClash';
// const TELEGRAM_APP_URL = 'tg://join?invite=lPRXbR-vjiNkODU1';
// const TELEGRAM_WEB_URL = 'https://t.me/+lPRXbR-vjiNkODU1';

@ComponentV2
export struct AboutPage {
  @Builder
  HeaderTitle() {
    DestinationTitle({ titleText: $r('app.string.tools_about') })
  }

  build() {
    ScrollDestination({
      heading: (): void => this.HeaderTitle()
    }) {
      Scroll() {
        AboutContent()
      }
      .width('100%').height('100%').align(Alignment.Top)
      .clipContent(ContentClipMode.SAFE_AREA).scrollBar(BarState.Off)
    }
  }
}

@ComponentV2
struct AboutContent {
  @Local private appStyle: AppearanceState = appAppearance;
  @Local conn: Connection = connection;
  private version: string =
    bundleManager.getBundleInfoForSelfSync(bundleManager.BundleFlag.GET_BUNDLE_INFO_DEFAULT).versionName;
  private context: common.UIAbilityContext = this.getUIContext().getHostContext() as common.UIAbilityContext;
  private mounted: boolean = true;

  aboutToDisappear(): void {
    this.mounted = false;
  }

  // 「交流群」已关闭（fork 自用，不需要上游 Telegram 群入口）。恢复入口时取消注释本段与下方 build 里的入口。
  // private copyTelegramLink(): void {
  //   pasteboard.getSystemPasteboard()
  //     .setData(pasteboard.createData(pasteboard.MIMETYPE_TEXT_PLAIN, TELEGRAM_WEB_URL))
  //     .then((): void => {
  //       if (this.mounted) {
  //         this.getUIContext().getPromptAction().showToast({ message: $r('app.string.about_telegram_copied') });
  //       }
  //     })
  //     .catch((): void => {});
  // }
  //
  // private openTelegram(): void {
  //   // 优先通过 tg:// 拉起原生客户端；未注册时自动复制群链接并回退浏览器，方便出境易/卓易通内直接粘贴。
  //   this.context.openLink(TELEGRAM_APP_URL).catch((): void => {
  //     this.copyTelegramLink();
  //     this.context.openLink(TELEGRAM_WEB_URL).catch((): void => {});
  //   });
  // }

  build() {
    Column() {
      Image($r('app.media.startIcon'))
        .width(88)
        .height(88)
        .borderRadius(20)
        .margin({ top: 24, bottom: 12 })
      Text($r('app.string.app_title'))
        .fontFamily(this.appStyle.fontFamily)
        .fontSize(22)
        .fontWeight(FontWeight.Bold)
        .fontColor($r('sys.color.font_primary'))
        .margin({ bottom: 24 })
      Column() {
        ListRow({ title: $r('app.string.about_version'), value: this.version, chevron: false })
        Divider().color(this.appStyle.palette.divider).margin({ left: 16, right: 16 })
        ListRow({
          title: $r('app.string.about_core'),
          value: this.conn.coreVersion !== '' ? `mihomo ${this.conn.coreVersion}` : $r('app.string.about_core_idle'),
          chevron: false
        })
        Divider().color(this.appStyle.palette.divider).margin({ left: 16, right: 16 })
        ListRow({ title: $r('app.string.about_license'), value: 'GPL-3.0', chevron: false })
        // 「源代码」「交流群」入口已关闭（fork 自用，不引导去上游仓库和上游 Telegram 群）。
        // 恢复时连同本段的两条 Divider 一并取消注释，保证「许可证」下方重新接上分组分隔线。
        // Divider().color(this.appStyle.palette.divider).margin({ left: 16, right: 16 })
        // ListRow({
        //   title: $r('app.string.about_source'),
        //   value: 'GitHub',
        //   onTap: () => {
        //     this.context.openLink(SOURCE_URL).catch(() => {});
        //   }
        // })
        // Divider().color(this.appStyle.palette.divider).margin({ left: 16, right: 16 })
        // Column() {
        //   ListRow({
        //     title: $r('app.string.about_telegram'),
        //     value: 'Telegram',
        //     onTap: (): void => {
        //       this.openTelegram();
        //     }
        //   })
        // }
        // .width('100%')
        // .priorityGesture(LongPressGesture().onAction((): void => {
        //   this.copyTelegramLink();
        // }))
      }
      .width('100%')
      .borderRadius(CARD_RADIUS)
      .clip(true)
      .backgroundColor(this.appStyle.palette.cardBackground)
    }
    .width('100%')
    .padding({ left: PAGE_GUTTER, right: PAGE_GUTTER })
  }
}
