import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:flutter/material.dart';
import 'show_box_component_model.dart';
export 'show_box_component_model.dart';

class ShowBoxComponentWidget extends StatefulWidget {
  const ShowBoxComponentWidget({super.key});

  @override
  State<ShowBoxComponentWidget> createState() => _ShowBoxComponentWidgetState();
}

class _ShowBoxComponentWidgetState extends State<ShowBoxComponentWidget> {
  late ShowBoxComponentModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ShowBoxComponentModel());

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsetsDirectional.fromSTEB(0.0, 10.0, 0.0, 0.0),
      child: InkWell(
        splashColor: Colors.transparent,
        focusColor: Colors.transparent,
        hoverColor: Colors.transparent,
        highlightColor: Colors.transparent,
        onTap: () async {
          await launchURL('https://showbox.ru/');
        },
        child: Container(
          width: 100.0,
          height: 32.0,
          decoration: BoxDecoration(
            color: FlutterFlowTheme.of(context).primary,
            image: DecorationImage(
              fit: BoxFit.cover,
              image: Image.asset(
                'assets/images/LogoShowBoxForAppFinal.png',
              ).image,
            ),
          ),
        ),
      ),
    );
  }
}
