import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'create_new_account_widget.dart' show CreateNewAccountWidget;
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class CreateNewAccountModel extends FlutterFlowModel<CreateNewAccountWidget> {
  ///  Local state fields for this page.

  String? userEmail;

  String? firstName;

  int? invitationID;

  DateTime? expireDate;

  ///  State fields for stateful widgets in this page.

  // State field(s) for invitationCode widget.
  FocusNode? invitationCodeFocusNode;
  TextEditingController? invitationCodeTextController;
  String? Function(BuildContext, String?)?
      invitationCodeTextControllerValidator;
  // State field(s) for email widget.
  FocusNode? emailFocusNode;
  TextEditingController? emailTextController;
  String? Function(BuildContext, String?)? emailTextControllerValidator;
  // State field(s) for password widget.
  FocusNode? passwordFocusNode;
  TextEditingController? passwordTextController;
  String? Function(BuildContext, String?)? passwordTextControllerValidator;
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode;
  TextEditingController? textController4;
  String? Function(BuildContext, String?)? textController4Validator;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    invitationCodeFocusNode?.dispose();
    invitationCodeTextController?.dispose();

    emailFocusNode?.dispose();
    emailTextController?.dispose();

    passwordFocusNode?.dispose();
    passwordTextController?.dispose();

    textFieldFocusNode?.dispose();
    textController4?.dispose();
  }
}
