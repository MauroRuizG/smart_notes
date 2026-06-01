import '/flutter_flow/flutter_flow_util.dart';
import 'note_editor_widget.dart' show NoteEditorWidget;
import 'package:flutter/material.dart';

class NoteEditorModel extends FlutterFlowModel<NoteEditorWidget> {
  // State fields for stateful widgets in this page.
  FocusNode? titleFocusNode;
  TextEditingController? titleTextController;
  String? Function(BuildContext, String?)? titleTextControllerValidator;

  FocusNode? contentFocusNode;
  TextEditingController? contentTextController;
  String? Function(BuildContext, String?)? contentTextControllerValidator;

  String? selectedCategory;
  bool isFavorite = false;
  bool isPinned = false;
  bool isArchived = false;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    titleFocusNode?.dispose();
    titleTextController?.dispose();

    contentFocusNode?.dispose();
    contentTextController?.dispose();
  }
}
