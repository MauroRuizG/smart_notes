import '/auth/supabase_auth/auth_util.dart';
import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'note_editor_model.dart';
export 'note_editor_model.dart';

class NoteEditorWidget extends StatefulWidget {
  const NoteEditorWidget({super.key, this.noteRow});
  final NotesRow? noteRow;

  static String routeName = 'NoteEditor';
  static String routePath = '/noteEditor';

  @override
  State<NoteEditorWidget> createState() => _NoteEditorWidgetState();
}

class _NoteEditorWidgetState extends State<NoteEditorWidget> {
  late NoteEditorModel _model;
  final scaffoldKey = GlobalKey<ScaffoldState>();
  bool _isLoading = false;

  final List<Map<String, dynamic>> _categories = [
    {'name': 'General', 'icon': Icons.description_outlined, 'color': Colors.blueGrey},
    {'name': 'Matemáticas', 'icon': Icons.calculate_outlined, 'color': Colors.blue},
    {'name': 'Física / Química', 'icon': Icons.science_outlined, 'color': Colors.green},
    {'name': 'Historia', 'icon': Icons.history_edu_outlined, 'color': Colors.orange},
    {'name': 'Programación', 'icon': Icons.code_outlined, 'color': Colors.purple},
    {'name': 'Arte / Literatura', 'icon': Icons.palette_outlined, 'color': Colors.pink},
  ];

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => NoteEditorModel());

    _model.titleTextController = TextEditingController(
      text: widget.noteRow?.title ?? '',
    );
    _model.titleFocusNode = FocusNode();

    _model.contentTextController = TextEditingController(
      text: widget.noteRow?.content ?? '',
    );
    _model.contentFocusNode = FocusNode();

    _model.selectedCategory = widget.noteRow?.category ?? 'General';
    _model.isFavorite = widget.noteRow?.isFavorite ?? false;
    _model.isPinned = widget.noteRow?.isPinned ?? false;
    _model.isArchived = widget.noteRow?.isArchived ?? false;
  }

  @override
  void dispose() {
    _model.dispose();
    super.dispose();
  }

  Future<void> _saveNote() async {
    final title = _model.titleTextController?.text.trim() ?? '';
    final content = _model.contentTextController?.text.trim() ?? '';

    if (title.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Por favor, escribe un título para tu nota.'),
          backgroundColor: Colors.redAccent,
        ),
      );
      return;
    }

    setState(() {
      _isLoading = true;
    });

    try {
      if (widget.noteRow == null) {
        // Create new note
        await NotesTable().insert({
          'user_id': currentUserUid,
          'title': title,
          'content': content,
          'category': _model.selectedCategory,
          'is_favorite': _model.isFavorite,
          'is_pinned': _model.isPinned,
          'is_archived': _model.isArchived,
        });
      } else {
        // Update existing note
        await NotesTable().update(
          data: {
            'title': title,
            'content': content,
            'category': _model.selectedCategory,
            'is_favorite': _model.isFavorite,
            'is_pinned': _model.isPinned,
            'is_archived': _model.isArchived,
            'updated_at': DateTime.now().toUtc().toIso8601String(),
          },
          matchingRows: (q) => q.eq('id', widget.noteRow!.id!),
        );
      }

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              widget.noteRow == null ? '¡Nota creada con éxito!' : '¡Nota actualizada!',
            ),
            backgroundColor: Colors.green,
          ),
        );
        Navigator.of(context).pop(true);
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error al guardar la nota: $e'),
            backgroundColor: Colors.redAccent,
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final primaryColor = FlutterFlowTheme.of(context).primary;
    final textTheme = FlutterFlowTheme.of(context);

    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: Scaffold(
        key: scaffoldKey,
        backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
        appBar: AppBar(
          backgroundColor: FlutterFlowTheme.of(context).secondaryBackground,
          iconTheme: IconThemeData(color: textTheme.primaryText),
          elevation: 0.0,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back_ios_new_rounded),
            onPressed: () => Navigator.of(context).pop(),
          ),
          title: Text(
            widget.noteRow == null ? 'Nueva Nota' : 'Editar Nota',
            style: textTheme.headlineMedium.override(
              font: GoogleFonts.outfit(fontWeight: FontWeight.w600),
              color: textTheme.primaryText,
              fontSize: 20.0,
            ),
          ),
          actions: [
            if (_isLoading)
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.0),
                child: Center(
                  child: SizedBox(
                    width: 20.0,
                    height: 20.0,
                    child: CircularProgressIndicator(strokeWidth: 2.0),
                  ),
                ),
              )
            else
              TextButton(
                onPressed: _saveNote,
                child: Text(
                  'Guardar',
                  style: GoogleFonts.outfit(
                    color: primaryColor,
                    fontWeight: FontWeight.bold,
                    fontSize: 16.0,
                  ),
                ),
              ),
          ],
          bottom: PreferredSize(
            preferredSize: const Size.fromHeight(1.0),
            child: Divider(
              height: 1.0,
              thickness: 1.0,
              color: FlutterFlowTheme.of(context).alternate,
            ),
          ),
        ),
        body: SafeArea(
          child: Column(
            children: [
              // Category selector bar
              Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: FlutterFlowTheme.of(context).secondaryBackground,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.fromLTRB(16.0, 12.0, 16.0, 4.0),
                      child: Text(
                        'MATERIA / CATEGORÍA',
                        style: textTheme.bodySmall.override(
                          font: GoogleFonts.outfit(fontWeight: FontWeight.w700),
                          color: textTheme.secondaryText,
                          letterSpacing: 1.0,
                        ),
                      ),
                    ),
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      padding: const EdgeInsets.fromLTRB(16.0, 4.0, 16.0, 16.0),
                      child: Row(
                        children: _categories.map((cat) {
                          final isSelected = _model.selectedCategory == cat['name'];
                          final catColor = cat['color'] as Color;
                          return Padding(
                            padding: const EdgeInsets.only(right: 8.0),
                            child: FilterChip(
                              label: Text(
                                cat['name'],
                                style: GoogleFonts.outfit(
                                  fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                                  color: isSelected ? Colors.white : textTheme.primaryText,
                                ),
                              ),
                              avatar: Icon(
                                cat['icon'],
                                color: isSelected ? Colors.white : catColor,
                                size: 16.0,
                              ),
                              selected: isSelected,
                              selectedColor: catColor,
                              checkmarkColor: Colors.white,
                              backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
                              onSelected: (selected) {
                                setState(() {
                                  _model.selectedCategory = cat['name'];
                                });
                              },
                            ),
                          );
                        }).toList(),
                      ),
                    ),
                  ],
                ),
              ),

              // Title and content editor area
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Container(
                    decoration: BoxDecoration(
                      color: FlutterFlowTheme.of(context).secondaryBackground,
                      borderRadius: BorderRadius.circular(16.0),
                      border: Border.all(
                        color: FlutterFlowTheme.of(context).alternate,
                        width: 1.0,
                      ),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        children: [
                          TextFormField(
                            controller: _model.titleTextController,
                            focusNode: _model.titleFocusNode,
                            decoration: InputDecoration(
                              hintText: 'Título de la Nota...',
                              hintStyle: textTheme.headlineSmall.override(
                                font: GoogleFonts.outfit(fontWeight: FontWeight.normal),
                                color: textTheme.secondaryText,
                              ),
                              border: InputBorder.none,
                            ),
                            style: textTheme.headlineSmall.override(
                              font: GoogleFonts.outfit(fontWeight: FontWeight.w600),
                              color: textTheme.primaryText,
                            ),
                            maxLines: 1,
                          ),
                          const Divider(thickness: 1.0),
                          Expanded(
                            child: TextFormField(
                              controller: _model.contentTextController,
                              focusNode: _model.contentFocusNode,
                              decoration: InputDecoration(
                                hintText: 'Comienza a escribir tus apuntes aquí...',
                                hintStyle: textTheme.bodyMedium.override(
                                  font: GoogleFonts.outfit(),
                                  color: textTheme.secondaryText,
                                ),
                                border: InputBorder.none,
                              ),
                              style: textTheme.bodyLarge.override(
                                font: GoogleFonts.outfit(),
                                color: textTheme.primaryText,
                              ),
                              maxLines: null,
                              keyboardType: TextInputType.multiline,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),

              // Quick action toggles
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
                decoration: BoxDecoration(
                  color: FlutterFlowTheme.of(context).secondaryBackground,
                  border: Border(
                    top: BorderSide(
                      color: FlutterFlowTheme.of(context).alternate,
                      width: 1.0,
                    ),
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    // Favorite Toggle
                    _ActionButton(
                      icon: _model.isFavorite ? Icons.favorite_rounded : Icons.favorite_outline_rounded,
                      label: 'Favorito',
                      color: _model.isFavorite ? Colors.redAccent : textTheme.secondaryText,
                      isActive: _model.isFavorite,
                      onTap: () {
                        setState(() {
                          _model.isFavorite = !_model.isFavorite;
                        });
                      },
                    ),
                    // Pin Toggle
                    _ActionButton(
                      icon: _model.isPinned ? Icons.push_pin_rounded : Icons.push_pin_outlined,
                      label: 'Fijar',
                      color: _model.isPinned ? Colors.amber : textTheme.secondaryText,
                      isActive: _model.isPinned,
                      onTap: () {
                        setState(() {
                          _model.isPinned = !_model.isPinned;
                        });
                      },
                    ),
                    // Archive Toggle
                    _ActionButton(
                      icon: _model.isArchived ? Icons.archive_rounded : Icons.archive_outlined,
                      label: 'Archivar',
                      color: _model.isArchived ? Colors.teal : textTheme.secondaryText,
                      isActive: _model.isArchived,
                      onTap: () {
                        setState(() {
                          _model.isArchived = !_model.isArchived;
                        });
                      },
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ActionButton extends StatelessWidget {
  const _ActionButton({
    required this.icon,
    required this.label,
    required this.color,
    required this.isActive,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final Color color;
  final bool isActive;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12.0),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: color, size: 24.0),
            const SizedBox(height: 4.0),
            Text(
              label,
              style: GoogleFonts.outfit(
                fontSize: 12.0,
                fontWeight: isActive ? FontWeight.bold : FontWeight.normal,
                color: color,
              ),
            ),
          ],
        ),
      ),
    ).animate(target: isActive ? 1.0 : 0.0).scale(
          begin: const Offset(1.0, 1.0),
          end: const Offset(1.1, 1.1),
          duration: 150.ms,
          curve: Curves.easeOutBack,
        );
  }
}
