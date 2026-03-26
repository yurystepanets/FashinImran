import '/components/show_box_component/show_box_component_widget.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'user_agreement_model.dart';
export 'user_agreement_model.dart';

class UserAgreementWidget extends StatefulWidget {
  const UserAgreementWidget({super.key});

  static String routeName = 'UserAgreement';
  static String routePath = '/userAgreement';

  @override
  State<UserAgreementWidget> createState() => _UserAgreementWidgetState();
}

class _UserAgreementWidgetState extends State<UserAgreementWidget> {
  late UserAgreementModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => UserAgreementModel());

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Title(
        title: 'UserAgreement',
        color: FlutterFlowTheme.of(context).primary.withAlpha(0XFF),
        child: GestureDetector(
          onTap: () {
            FocusScope.of(context).unfocus();
            FocusManager.instance.primaryFocus?.unfocus();
          },
          child: Scaffold(
            key: scaffoldKey,
            backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
            appBar: AppBar(
              backgroundColor: FlutterFlowTheme.of(context).primary,
              automaticallyImplyLeading: false,
              leading: FlutterFlowIconButton(
                buttonSize: 50.0,
                icon: Icon(
                  Icons.arrow_back_rounded,
                  color: FlutterFlowTheme.of(context).primary900,
                  size: 30.0,
                ),
                onPressed: () async {
                  context.pop();
                },
              ),
              actions: [
                Container(
                  width: 100.0,
                  height: 100.0,
                  decoration: BoxDecoration(),
                ),
              ],
              centerTitle: true,
              elevation: 1.0,
            ),
            body: SafeArea(
              top: true,
              child: Padding(
                padding: EdgeInsetsDirectional.fromSTEB(15.0, 15.0, 15.0, 0.0),
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.max,
                    children: [
                      Container(
                        width: double.infinity,
                        decoration: BoxDecoration(),
                        child: Text(
                          'ПОЛЬЗОВАТЕЛЬСКОЕ СОГЛАШЕНИЕ\n\nНастоящее Пользовательское соглашение (\"Соглашение\") регламентирует условия предоставления услуг мобильным приложением «Orhida» (\"Приложение\"), принадлежащему ИП Карибова Бэла Гатемовна, ИНН090109160786, почтовый адрес: 369012, Россия, Карачаево-Черкесская Респ., г. Черкесск, 2-ая Полевая ул, д. 12, далее именуемое «Исполнитель». Используя данное приложение, Вы соглашаетесь соблюдать изложенные ниже условия и обязательства.\n\n1. Определение терминов\nПользователь: физическое лицо, использующее Приложение.\nИсполнитель: принадлежащему ИП Карибова Бэла Гатемовна, ИНН090109160786.\n\nУслуги: набор функций и возможностей, предоставляемых Исполнителем посредством Приложения.\n\nПерсональные данные: любые сведения, предоставленные Пользователем и позволяющие идентифицировать личность Пользователя, такие как имя, адрес электронной почты, номер телефона.\n\n2. Предмет соглашения\nИспользуя Приложение, Пользователь получает возможность пользоваться Услугами согласно функциональности Приложения. Настоящим Соглашением регулируется порядок оказания Услуг, правовая ответственность сторон и основные принципы взаимодействия между Исполнителем и Пользователем.\n\n3. Предоставление услуги\nИспользование Приложения осуществляется бесплатно, если иное не предусмотрено специальными предложениями или тарифами, действующими в рамках Приложения.\n\n4. Порядок пользования Приложением\nДля полноценного использования всех функций Приложения Пользователь должен пройти процедуру регистрации, предоставив необходимые персональные данные.\nРегистрация предполагает принятие условий настоящего Соглашения и Согласия на обработку персональных данных в соответствии с Политикой конфиденциальности.\nПользователь самостоятельно несет ответственность за безопасность своего аккаунта, включая сохранность учетных данных (логин/пароль). Любые действия, совершенные с использованием аккаунта Пользователя, считаются действиями самого Пользователя.\n\n5. Обязанности Пользователя\nПользователь обязуется:\nСоблюдать требования законодательства Российской Федерации и настоящего Соглашения при пользовании Приложением.\nНе распространять конфиденциальную информацию третьих лиц и не нарушать авторские права.\nИспользовать Приложение добросовестно и не злоупотреблять функциями Приложения.\n\n6. Права и обязанности Исполнителя\nИсполнитель имеет право:\nЗапрашивать необходимую информацию у Пользователя для улучшения качества обслуживания.\nВносить изменения в настоящее Соглашение с уведомлением Пользователей путем публикации обновленной версии документа.\nОграничивать доступ Пользователю к использованию Приложения в случаях нарушения условий настоящего Соглашения.\n\nИсполнитель обязуется:\n\nХранить и обрабатывать персональные данные Пользователя в строгом соответствии с требованиями российского законодательства.\nЗаблаговременно информировать Пользователя о любых изменениях в условиях использования Приложения.\n\n7. Конфиденциальность и защита персональных данных\nОбработка персональных данных Пользователя производится строго в целях функционирования Приложения и предоставляется Исполнителю исключительно с целью реализации функционала Приложения. Перечень собираемых данных включает:\n    Имя;\n    Адрес электронной почты;\n    Номер телефона.\nПодробнее условия обработки и защиты персональных данных регулируются отдельной Политикой конфиденциальности, доступной внутри Приложения.\n\n8. Ответственность сторон\nИсполнитель не несет ответственности за убытки, возникшие вследствие неправомерных действий третьих лиц или сбоев технических средств вне контроля Исполнителя.\nПользователь несет полную ответственность за достоверность представляемых сведений и соблюдение правил пользования Приложением.\n\n9. Заключительные положения\nДействие настоящего Соглашения начинается с момента начала использования Приложения Пользователем и действует бессрочно либо до прекращения использования Приложения Пользователем.\nИсполнитель вправе изменять условия настоящего Соглашения в одностороннем порядке, предварительно уведомляя Пользователей путем размещения актуальной редакции на сайте или в самом Приложении.\n\nПоследняя редакция: 23.06.2025\n\nИП Карибова Бэла Гатемовна\nИНН090109160786\nТелефон: +7 936 163-09-09\nЭлектронная почта: zakaz@orhidakids.ru\nПочтовый адрес: 369012, Россия, Карачаево-Черкесская Респ., г. Черкесск, 2-ая Полевая ул, д. 12. \n\nКонтакты поддержки: dmitry.showbox@gmail.com\n',
                          style:
                              FlutterFlowTheme.of(context).bodyMedium.override(
                                    font: GoogleFonts.ptSans(
                                      fontWeight: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .fontWeight,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .fontStyle,
                                    ),
                                    letterSpacing: 0.0,
                                    fontWeight: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontStyle,
                                  ),
                        ),
                      ),
                      Padding(
                        padding:
                            EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 20.0),
                        child: Container(
                          width: 100.0,
                          decoration: BoxDecoration(),
                          child: wrapWithModel(
                            model: _model.showBoxComponentModel,
                            updateCallback: () => safeSetState(() {}),
                            child: ShowBoxComponentWidget(),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ));
  }
}
