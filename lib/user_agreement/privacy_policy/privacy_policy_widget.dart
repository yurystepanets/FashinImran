import '/components/show_box_component/show_box_component_widget.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'privacy_policy_model.dart';
export 'privacy_policy_model.dart';

class PrivacyPolicyWidget extends StatefulWidget {
  const PrivacyPolicyWidget({super.key});

  static String routeName = 'PrivacyPolicy';
  static String routePath = '/privacyPolicy';

  @override
  State<PrivacyPolicyWidget> createState() => _PrivacyPolicyWidgetState();
}

class _PrivacyPolicyWidgetState extends State<PrivacyPolicyWidget> {
  late PrivacyPolicyModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => PrivacyPolicyModel());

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
        title: 'PrivacyPolicy',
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
                        child: RichText(
                          textScaler: MediaQuery.of(context).textScaler,
                          text: TextSpan(
                            children: [
                              TextSpan(
                                text:
                                    'Политика конфиденциальности\n\nНастоящая Политика конфиденциальности описывает, каким образом ИП Карибова Бэла Гатемовна, ИНН090109160786, почтовый адрес: 369012, Россия, Карачаево-Черкесская Респ., г. Черкесск, 2-ая Полевая ул, д. 12  обрабатывает ваши персональные данные при использовании нашего мобильного приложения “Orhida”. Мы стремимся обеспечить безопасность ваших личных данных и соблюдаем законодательство РФ о защите персональных данных.\n\nНастоящая Политика конфиденциальности размещена по адресу: ',
                                style: FlutterFlowTheme.of(context)
                                    .bodyMedium
                                    .override(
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
                              TextSpan(
                                text:
                                    'https://orhidakids.ru/app_privacy_policy',
                                style: FlutterFlowTheme.of(context)
                                    .bodyMedium
                                    .override(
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
                                      decoration: TextDecoration.underline,
                                    ),
                                mouseCursor: SystemMouseCursors.click,
                                recognizer: TapGestureRecognizer()
                                  ..onTap = () async {
                                    await launchURL(
                                        'https://orhidakids.ru/app_privacy_policy');
                                  },
                              ),
                              TextSpan(
                                text:
                                    '\n\nСбор персональных данных\n\nМы собираем следующие виды персональных данных при вашей регистрации в нашем приложении:\n— Имя;\n— Адрес электронной почты;\n— Номер телефона.\n\nЭти данные необходимы нам для выполнения наших обязательств перед вами, включая предоставление услуг, отправку уведомлений и улучшение качества обслуживания.\n\nИспользование персональных данных\n\nПерсональные данные, собранные нами, могут использоваться для следующих целей:\n— Идентификация вас как пользователя приложения;\n— Обеспечение функционирования приложения и его возможностей;\n— Отправка вам информационных сообщений, новостей и обновлений, связанных с приложением;\n— Улучшение качества предоставляемых услуг и разработка новых функций;\n— Выполнение требований законодательства.\n\nПередача персональных данных\n\nМы можем передавать ваши персональные данные следующим категориям лиц:\n— Нашим партнерам и подрядчикам, которые помогают нам обеспечивать работу приложения (например, поставщики услуг хостинга);\n— Государственным органам и другим организациям в случаях, предусмотренных законодательством РФ.\n\nПередача данных осуществляется исключительно в целях обеспечения выполнения наших обязательств перед вами и в рамках действующего законодательства.\n\nХранение персональных данных\n\nМы храним ваши персональные данные до тех пор, пока это необходимо для достижения целей, указанных в настоящей Политике конфиденциальности, либо до момента вашего обращения с просьбой удалить ваши данные.\n\nВаши права\nВы имеете право:\n— Запрашивать информацию о ваших персональных данных, которые мы обрабатываем;\n— Требовать исправления или удаления ваших персональных данных;\n— Отозвать свое согласие на обработку персональных данных;\n— Подавать жалобы в отношении обработки ваших персональных данных.\n\nДля реализации этих прав, пожалуйста, свяжитесь с поддержкой: dmitry.showbox@gmail.com\n\nИзменения в Политике конфиденциальности\n\nМы оставляем за собой право вносить изменения в настоящую Политику конфиденциальности. В случае внесения существенных изменений, мы уведомим вас об этом через приложение или иным способом.\n\nКонтакты\n\nПо любым вопросам, связанным с обработкой ваших персональных данных, пожалуйста, обращайтесь по следующему адресу:\n\nИП Карибова Бэла Гатемовна\nИНН90 109 160 786\nТелефон: +7 936 163-09-09\nЭлектронная почта: zakaz@orhidakids.ru\nПочтовый адрес: 369 012, Россия, Карачаево-Черкесская Респ., г. Черкесск, 2-ая Полевая ул, д. 12.\n\nКонтакты поддержки: dmitry.showbox@gmail.com\n\nПоследняя редакция: 10.07.2025',
                                style: FlutterFlowTheme.of(context)
                                    .bodyMedium
                                    .override(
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
                              )
                            ],
                            style: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .override(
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
