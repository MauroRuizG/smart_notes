import '/auth/supabase_auth/auth_util.dart';
import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/main.dart';
import '/index.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lottie/lottie.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'welcome_model.dart';
export 'welcome_model.dart';

class WelcomeWidget extends StatefulWidget {
  const WelcomeWidget({super.key});

  static String routeName = 'Welcome';
  static String routePath = '/welcome';

  @override
  State<WelcomeWidget> createState() => _WelcomeWidgetState();
}

class _WelcomeWidgetState extends State<WelcomeWidget> {
  late WelcomeModel _model;
  final scaffoldKey = GlobalKey<ScaffoldState>();

  List<NotesRow> _allNotes = [];
  List<NotesRow> _filteredNotes = [];
  bool _isLoading = false;

  final List<Map<String, dynamic>> _categories = [
    {'name': 'Todas', 'icon': Icons.grid_view_rounded, 'color': Colors.indigo},
    {
      'name': 'General',
      'icon': Icons.description_outlined,
      'color': Colors.blueGrey
    },
    {
      'name': 'Matemáticas',
      'icon': Icons.calculate_outlined,
      'color': Colors.blue
    },
    {
      'name': 'Física / Química',
      'icon': Icons.science_outlined,
      'color': Colors.green
    },
    {
      'name': 'Historia',
      'icon': Icons.history_edu_outlined,
      'color': Colors.orange
    },
    {
      'name': 'Programación',
      'icon': Icons.code_outlined,
      'color': Colors.purple
    },
    {
      'name': 'Arte / Literatura',
      'icon': Icons.palette_outlined,
      'color': Colors.pink
    },
  ];

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => WelcomeModel());
    _model.searchTextController = TextEditingController();
    _model.searchFocusNode = FocusNode();

    _model.searchTextController!.addListener(_applyFilters);

    // Initial notes & weather fetch
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _refreshNotes();
      _fetchWeather();
    });
  }

  @override
  void dispose() {
    _model.searchTextController!.removeListener(_applyFilters);
    _model.dispose();
    super.dispose();
  }

  Future<void> _fetchWeather() async {
    if (!mounted) return;
    setState(() {
      _model.isWeatherLoading = true;
      _model.isWeatherError = false;
    });

    try {
      final response = await http.get(Uri.parse(
          'https://api.open-meteo.com/v1/forecast?latitude=23.7369&longitude=-99.1411&current=temperature_2m,relative_humidity_2m,weather_code,wind_speed_10m&timezone=auto'));

      if (response.statusCode == 200) {
        final decoded = json.decode(response.body);
        if (mounted) {
          setState(() {
            _model.weatherData = decoded;
            _model.isWeatherLoading = false;
          });
        }
      } else {
        if (mounted) {
          setState(() {
            _model.isWeatherError = true;
            _model.isWeatherLoading = false;
          });
        }
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _model.isWeatherError = true;
          _model.isWeatherLoading = false;
        });
      }
    }
  }

  IconData _getWeatherIcon(int? weatherCode) {
    if (weatherCode == null) return Icons.wb_cloudy_rounded;
    switch (weatherCode) {
      case 0:
        return Icons.wb_sunny_rounded;
      case 1:
      case 2:
      case 3:
        return Icons.wb_cloudy_rounded;
      case 45:
      case 48:
        return Icons.blur_on_rounded;
      case 51:
      case 53:
      case 55:
      case 61:
      case 63:
      case 65:
        return Icons.grain_rounded;
      case 71:
      case 73:
      case 75:
        return Icons.ac_unit_rounded;
      case 80:
      case 81:
      case 82:
        return Icons.umbrella_rounded;
      case 95:
      case 96:
      case 99:
        return Icons.thunderstorm_rounded;
      default:
        return Icons.wb_cloudy_rounded;
    }
  }

  Color _getWeatherIconColor(int? weatherCode) {
    if (weatherCode == null) return Colors.grey;
    switch (weatherCode) {
      case 0:
        return Colors.amber;
      case 1:
      case 2:
      case 3:
        return Colors.blueGrey;
      case 45:
      case 48:
        return Colors.grey;
      case 51:
      case 53:
      case 55:
      case 61:
      case 63:
      case 65:
        return Colors.blue;
      case 71:
      case 73:
      case 75:
        return Colors.lightBlueAccent;
      case 80:
      case 81:
      case 82:
        return Colors.blue;
      case 95:
      case 96:
      case 99:
        return Colors.purple;
      default:
        return Colors.grey;
    }
  }

  String _getWeatherDescription(int? weatherCode) {
    if (weatherCode == null) return 'Desconocido';
    switch (weatherCode) {
      case 0:
        return 'Despejado';
      case 1:
        return 'Principalmente despejado';
      case 2:
        return 'Parcialmente nublado';
      case 3:
        return 'Nublado';
      case 45:
        return 'Niebla';
      case 48:
        return 'Niebla con escarcha';
      case 51:
        return 'Llovizna ligera';
      case 53:
        return 'Llovizna moderada';
      case 55:
        return 'Llovizna densa';
      case 61:
        return 'Lluvia ligera';
      case 63:
        return 'Lluvia moderada';
      case 65:
        return 'Lluvia fuerte';
      case 71:
        return 'Nevada ligera';
      case 73:
        return 'Nevada moderada';
      case 75:
        return 'Nevada fuerte';
      case 80:
        return 'Lluvias ligeras';
      case 81:
        return 'Lluvias moderadas';
      case 82:
        return 'Lluvias violentas';
      case 95:
        return 'Tormenta eléctrica';
      case 96:
      case 99:
        return 'Tormenta con granizo';
      default:
        return 'Nublado';
    }
  }

  String _getStudyRecommendation(double? temp) {
    if (temp == null) return 'Planea tu sesión de estudio según el clima actual.';
    if (temp > 30.0) {
      return '¡Hace calor! Recomiendo estudiar en un lugar fresco y mantenerte hidratado. 💧';
    } else if (temp < 18.0) {
      return 'Clima fresco. Prepárate una bebida caliente para acompañar tu estudio. ☕';
    } else {
      return 'Temperatura templada e ideal para concentrarse al máximo. ¡A estudiar! 📚';
    }
  }

  Future<void> _refreshNotes() async {
    if (!mounted) return;
    setState(() {
      _isLoading = true;
    });

    _fetchWeather();

    try {
      final rows = await NotesTable().queryRows(
        queryFn: (q) => q
            .eq('user_id', currentUserUid)
            .order('created_at', ascending: false),
      );
      if (mounted) {
        setState(() {
          _allNotes = rows;
          _applyFilters();
        });
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error al cargar notas: $e'),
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

  void _applyFilters() {
    final query = _model.searchTextController?.text.toLowerCase() ?? '';
    setState(() {
      _filteredNotes = _allNotes.where((note) {
        // Status filter (Archived vs Active)
        if (_model.selectedStatus == 'Archivadas') {
          if (note.isArchived != true) return false;
        } else {
          if (note.isArchived == true) return false;
        }

        // Pinned and Favorites filters
        if (_model.selectedStatus == 'Fijadas' && note.isPinned != true)
          return false;
        if (_model.selectedStatus == 'Favoritas' && note.isFavorite != true)
          return false;

        // Category filter
        if (_model.selectedCategory != 'Todas' &&
            note.category != _model.selectedCategory) return false;

        // Search text query
        if (query.isNotEmpty) {
          final titleMatch = note.title.toLowerCase().contains(query);
          final contentMatch =
              (note.content ?? '').toLowerCase().contains(query);
          if (!titleMatch && !contentMatch) return false;
        }

        return true;
      }).toList();
    });
  }

  Future<void> _toggleFavorite(NotesRow note) async {
    final newFav = !(note.isFavorite ?? false);
    try {
      await NotesTable().update(
        data: {'is_favorite': newFav},
        matchingRows: (q) => q.eq('id', note.id!),
      );
      await _refreshNotes();
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error: $e'), backgroundColor: Colors.redAccent),
      );
    }
  }

  Future<void> _togglePin(NotesRow note) async {
    final newPinned = !(note.isPinned ?? false);
    try {
      await NotesTable().update(
        data: {'is_pinned': newPinned},
        matchingRows: (q) => q.eq('id', note.id!),
      );
      await _refreshNotes();
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error: $e'), backgroundColor: Colors.redAccent),
      );
    }
  }

  Future<void> _toggleArchive(NotesRow note) async {
    final newArchived = !(note.isArchived ?? false);
    try {
      await NotesTable().update(
        data: {'is_archived': newArchived},
        matchingRows: (q) => q.eq('id', note.id!),
      );
      await _refreshNotes();
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content:
                Text(newArchived ? 'Nota archivada.' : 'Nota desarchivada.'),
            backgroundColor: Colors.teal,
            action: SnackBarAction(
              label: 'Deshacer',
              textColor: Colors.white,
              onPressed: () => _toggleArchive(note),
            ),
          ),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error: $e'), backgroundColor: Colors.redAccent),
      );
    }
  }

  Future<void> _deleteNote(NotesRow note) async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(
          '¿Eliminar nota?',
          style: GoogleFonts.outfit(fontWeight: FontWeight.bold),
        ),
        content: Text(
          '¿Estás seguro de que quieres eliminar "${note.title}"? Esta acción no se puede deshacer.',
          style: GoogleFonts.outfit(),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child:
                Text('Cancelar', style: GoogleFonts.outfit(color: Colors.grey)),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text('Eliminar',
                style: GoogleFonts.outfit(
                    color: Colors.redAccent, fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );

    if (confirm == true) {
      try {
        await NotesTable().delete(matchingRows: (q) => q.eq('id', note.id!));
        await _refreshNotes();
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
                content: Text('Nota eliminada con éxito.'),
                backgroundColor: Colors.green),
          );
        }
      } catch (e) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
                content: Text('Error al eliminar: $e'),
                backgroundColor: Colors.redAccent),
          );
        }
      }
    }
  }

  Color _getCategoryColor(String? catName) {
    final cat = _categories.firstWhere((element) => element['name'] == catName,
        orElse: () => _categories[1]);
    return cat['color'] as Color;
  }

  @override
  Widget build(BuildContext context) {
    final theme = FlutterFlowTheme.of(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final userGreetingName = currentUserDisplayName.isNotEmpty
        ? currentUserDisplayName
        : (currentUserEmail.isNotEmpty
            ? currentUserEmail.split('@').first
            : 'Estudiante');

    // Separate pinned notes for the top section (only shown when in 'Todas' tab and category is 'Todas')
    final pinnedNotes = _allNotes
        .where((note) => note.isPinned == true && note.isArchived != true)
        .toList();
    final hasPinned = pinnedNotes.isNotEmpty &&
        _model.selectedStatus == 'Todas' &&
        _model.selectedCategory == 'Todas';

    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: Scaffold(
        key: scaffoldKey,
        backgroundColor: theme.primaryBackground,
        floatingActionButton: FloatingActionButton(
          onPressed: () async {
            final result = await Navigator.of(context).push(
              MaterialPageRoute(builder: (context) => const NoteEditorWidget()),
            );
            if (result == true) {
              _refreshNotes();
            }
          },
          backgroundColor: theme.primary,
          elevation: 4.0,
          child: Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: LinearGradient(
                colors: [theme.primary, theme.secondary],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child:
                const Icon(Icons.add_rounded, color: Colors.white, size: 30.0),
          ),
        )
            .animate()
            .scale(delay: 300.ms, duration: 400.ms, curve: Curves.elasticOut),
        body: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Padding(
                padding: const EdgeInsets.fromLTRB(20.0, 16.0, 20.0, 8.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '¡Hola, $userGreetingName! 👋',
                          style: theme.headlineMedium.override(
                            font:
                                GoogleFonts.outfit(fontWeight: FontWeight.bold),
                            color: theme.primaryText,
                            fontSize: 24.0,
                          ),
                        ),
                        Text(
                          'MenteVault • Escuela',
                          style: theme.bodyMedium.override(
                            font: GoogleFonts.outfit(),
                            color: theme.secondaryText,
                            fontSize: 14.0,
                          ),
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        // Theme Toggle
                        IconButton(
                          icon: Icon(
                            isDark
                                ? Icons.light_mode_rounded
                                : Icons.dark_mode_rounded,
                            color: theme.primaryText,
                          ),
                          onPressed: () {
                            MyApp.of(context).setThemeMode(
                              isDark ? ThemeMode.light : ThemeMode.dark,
                            );
                          },
                        ),
                        const SizedBox(width: 8.0),
                        // Logout
                        IconButton(
                          icon: const Icon(Icons.logout_rounded,
                              color: Colors.redAccent),
                          onPressed: () async {
                            GoRouter.of(context).prepareAuthEvent();
                            await authManager.signOut();
                            GoRouter.of(context).clearRedirectLocation();
                            if (mounted) {
                              context.goNamedAuth(LoginInicialWidget.routeName,
                                  context.mounted);
                            }
                          },
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              // Search Bar
              Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 20.0, vertical: 8.0),
                child: Container(
                  decoration: BoxDecoration(
                    color: theme.secondaryBackground,
                    borderRadius: BorderRadius.circular(16.0),
                    border: Border.all(color: theme.alternate, width: 1.0),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16.0),
                    child: Row(
                      children: [
                        Icon(Icons.search_rounded,
                            color: theme.secondaryText, size: 22.0),
                        const SizedBox(width: 12.0),
                        Expanded(
                          child: TextFormField(
                            controller: _model.searchTextController,
                            focusNode: _model.searchFocusNode,
                            decoration: InputDecoration(
                              hintText:
                                  'Buscar notas por título o contenido...',
                              hintStyle: theme.bodyMedium.override(
                                font: GoogleFonts.outfit(),
                                color: theme.secondaryText,
                              ),
                              border: InputBorder.none,
                            ),
                            style: theme.bodyLarge.override(
                              font: GoogleFonts.outfit(),
                              color: theme.primaryText,
                            ),
                          ),
                        ),
                        if (_model.searchTextController!.text.isNotEmpty)
                          IconButton(
                            icon: const Icon(Icons.clear_rounded, size: 18.0),
                            onPressed: () {
                              setState(() {
                                _model.searchTextController!.clear();
                              });
                            },
                          ),
                      ],
                    ),
                  ),
                ),
              ),

              // Weather Card
              if (_model.isWeatherLoading)
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 8.0),
                  child: Container(
                    height: 120.0,
                    decoration: BoxDecoration(
                      color: theme.secondaryBackground,
                      borderRadius: BorderRadius.circular(16.0),
                      border: Border.all(color: theme.alternate, width: 1.0),
                    ),
                    child: Center(
                      child: CircularProgressIndicator(
                        valueColor: AlwaysStoppedAnimation<Color>(theme.primary),
                      ),
                    ),
                  ),
                )
              else if (_model.isWeatherError)
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 8.0),
                  child: Container(
                    decoration: BoxDecoration(
                      color: theme.secondaryBackground,
                      borderRadius: BorderRadius.circular(16.0),
                      border: Border.all(color: theme.alternate, width: 1.0),
                    ),
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Icon(Icons.cloud_off_rounded, color: Colors.redAccent, size: 24.0),
                            const SizedBox(width: 8.0),
                            Text(
                              'Error al cargar el clima.',
                              style: theme.bodyMedium.override(
                                font: GoogleFonts.outfit(fontWeight: FontWeight.w500),
                                color: theme.primaryText,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8.0),
                        TextButton.icon(
                          onPressed: _fetchWeather,
                          icon: const Icon(Icons.refresh_rounded, size: 16.0),
                          label: Text(
                            'Reintentar',
                            style: GoogleFonts.outfit(fontWeight: FontWeight.bold),
                          ),
                          style: TextButton.styleFrom(
                            foregroundColor: theme.primary,
                          ),
                        ),
                      ],
                    ),
                  ),
                )
              else if (_model.weatherData != null)
                Builder(
                  builder: (context) {
                    final current = _model.weatherData!['current'];
                    final temp = castToType<double>(current['temperature_2m']) ?? 0.0;
                    final humidity = current['relative_humidity_2m'] ?? 0;
                    final wind = castToType<double>(current['wind_speed_10m']) ?? 0.0;
                    final weatherCode = current['weather_code'] ?? 0;
                    final rawTime = current['time'] ?? '';
                    String formattedTime = '';
                    try {
                      formattedTime = DateFormat('dd MMM, HH:mm', 'es').format(DateTime.parse(rawTime));
                    } catch (_) {
                      formattedTime = rawTime;
                    }

                    return Container(
                      margin: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 8.0),
                      decoration: BoxDecoration(
                        color: theme.secondaryBackground,
                        borderRadius: BorderRadius.circular(16.0),
                        border: Border.all(color: theme.alternate, width: 1.0),
                        boxShadow: [
                          BoxShadow(
                            blurRadius: 4.0,
                            color: Colors.black.withValues(alpha: 0.03),
                            offset: const Offset(0, 2),
                          )
                        ],
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Row(
                                  children: [
                                    Icon(
                                      _getWeatherIcon(weatherCode),
                                      color: _getWeatherIconColor(weatherCode),
                                      size: 24.0,
                                    ),
                                    const SizedBox(width: 8.0),
                                    Text(
                                      'Clima para estudiar',
                                      style: theme.bodyMedium.override(
                                        font: GoogleFonts.outfit(fontWeight: FontWeight.bold),
                                        color: theme.primaryText,
                                        fontSize: 16.0,
                                      ),
                                    ),
                                  ],
                                ),
                                Text(
                                  'Ciudad Victoria',
                                  style: theme.bodySmall.override(
                                    font: GoogleFonts.outfit(),
                                    color: theme.secondaryText,
                                    fontSize: 12.0,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 12.0),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      '${temp.toStringAsFixed(1)}°C',
                                      style: theme.headlineLarge.override(
                                        font: GoogleFonts.outfit(fontWeight: FontWeight.bold),
                                        color: theme.primaryText,
                                        fontSize: 32.0,
                                      ),
                                    ),
                                    Text(
                                      _getWeatherDescription(weatherCode),
                                      style: theme.bodyMedium.override(
                                        font: GoogleFonts.outfit(),
                                        color: theme.secondaryText,
                                        fontSize: 13.0,
                                      ),
                                    ),
                                  ],
                                ),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.end,
                                  children: [
                                    Row(
                                      children: [
                                        Icon(Icons.water_drop_outlined, color: theme.secondaryText, size: 14.0),
                                        const SizedBox(width: 4.0),
                                        Text(
                                          'Humedad: $humidity%',
                                          style: theme.bodySmall.override(
                                            font: GoogleFonts.outfit(),
                                            color: theme.primaryText,
                                            fontSize: 12.0,
                                          ),
                                        ),
                                      ],
                                    ),
                                    const SizedBox(height: 4.0),
                                    Row(
                                      children: [
                                        Icon(Icons.air_rounded, color: theme.secondaryText, size: 14.0),
                                        const SizedBox(width: 4.0),
                                        Text(
                                          'Viento: ${wind.toStringAsFixed(1)} km/h',
                                          style: theme.bodySmall.override(
                                            font: GoogleFonts.outfit(),
                                            color: theme.primaryText,
                                            fontSize: 12.0,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ],
                            ),
                            const SizedBox(height: 12.0),
                            const Divider(height: 1.0, thickness: 1.0),
                            const SizedBox(height: 8.0),
                            Text(
                              _getStudyRecommendation(temp),
                              style: theme.bodyMedium.override(
                                font: GoogleFonts.outfit(fontStyle: FontStyle.italic),
                                color: theme.secondaryText,
                                fontSize: 12.0,
                              ),
                            ),
                            const SizedBox(height: 6.0),
                            Align(
                              alignment: Alignment.bottomRight,
                              child: Text(
                                'Actualizado: $formattedTime',
                                style: theme.bodySmall.override(
                                  font: GoogleFonts.outfit(),
                                  color: theme.secondaryText.applyAlpha(0.7),
                                  fontSize: 9.0,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  }
                ),

              // Status Filter Tabs (Todas, Fijadas, Favoritas, Archivadas)
              Padding(
                padding: const EdgeInsets.symmetric(
                    horizontal: 20.0, vertical: 12.0),
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: ['Todas', 'Fijadas', 'Favoritas', 'Archivadas']
                        .map((status) {
                      final isSelected = _model.selectedStatus == status;
                      return Padding(
                        padding: const EdgeInsets.only(right: 8.0),
                        child: InkWell(
                          onTap: () {
                            setState(() {
                              _model.selectedStatus = status;
                              _applyFilters();
                            });
                          },
                          borderRadius: BorderRadius.circular(30.0),
                          child: Container(
                            decoration: BoxDecoration(
                              color: isSelected
                                  ? theme.primary
                                  : theme.secondaryBackground,
                              borderRadius: BorderRadius.circular(30.0),
                              border: Border.all(
                                color: isSelected
                                    ? Colors.transparent
                                    : theme.alternate,
                                width: 1.0,
                              ),
                            ),
                            padding: const EdgeInsets.symmetric(
                                horizontal: 18.0, vertical: 10.0),
                            child: Text(
                              status,
                              style: GoogleFonts.outfit(
                                fontWeight: isSelected
                                    ? FontWeight.bold
                                    : FontWeight.w500,
                                color: isSelected
                                    ? Colors.white
                                    : theme.primaryText,
                                fontSize: 14.0,
                              ),
                            ),
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ),
              ),

              // Category Chip Filters
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(
                        horizontal: 20.0, vertical: 4.0),
                    child: Row(
                      children: _categories.map((cat) {
                        final isSelected =
                            _model.selectedCategory == cat['name'];
                        final catColor = cat['color'] as Color;
                        return Padding(
                          padding: const EdgeInsets.only(right: 8.0),
                          child: ChoiceChip(
                            label: Text(
                              cat['name'],
                              style: GoogleFonts.outfit(
                                color: isSelected
                                    ? Colors.white
                                    : theme.primaryText,
                                fontSize: 13.0,
                                fontWeight: isSelected
                                    ? FontWeight.bold
                                    : FontWeight.normal,
                              ),
                            ),
                            avatar: Icon(
                              cat['icon'],
                              color: isSelected ? Colors.white : catColor,
                              size: 14.0,
                            ),
                            selected: isSelected,
                            selectedColor: catColor,
                            backgroundColor: theme.secondaryBackground,
                            onSelected: (selected) {
                              setState(() {
                                _model.selectedCategory = cat['name'];
                                _applyFilters();
                              });
                            },
                          ),
                        );
                      }).toList(),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 12.0),

              // Main content area
              Expanded(
                child: RefreshIndicator(
                  onRefresh: _refreshNotes,
                  color: theme.primary,
                  child: _isLoading
                      ? Center(
                          child: CircularProgressIndicator(
                            valueColor:
                                AlwaysStoppedAnimation<Color>(theme.primary),
                          ),
                        )
                      : CustomScrollView(
                          physics: const AlwaysScrollableScrollPhysics(),
                          slivers: [
                            // Pinned Notes Horizontal Section
                            if (hasPinned) ...[
                              SliverToBoxAdapter(
                                child: Padding(
                                  padding: const EdgeInsets.fromLTRB(
                                      20.0, 8.0, 20.0, 8.0),
                                  child: Row(
                                    children: [
                                      const Icon(Icons.push_pin_rounded,
                                          color: Colors.amber, size: 18.0),
                                      const SizedBox(width: 8.0),
                                      Text(
                                        'Fijadas',
                                        style: theme.bodyMedium.override(
                                          font: GoogleFonts.outfit(
                                              fontWeight: FontWeight.bold),
                                          color: theme.primaryText,
                                          fontSize: 16.0,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              SliverToBoxAdapter(
                                child: SizedBox(
                                  height: 160.0,
                                  child: ListView.builder(
                                    scrollDirection: Axis.horizontal,
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 16.0),
                                    itemCount: pinnedNotes.length,
                                    itemBuilder: (context, index) {
                                      final note = pinnedNotes[index];
                                      return _buildPinnedNoteCard(note);
                                    },
                                  ),
                                ),
                              ),
                              const SliverToBoxAdapter(
                                  child: SizedBox(height: 16.0)),
                            ],

                            // Normal Notes Title
                            if (_filteredNotes.isNotEmpty)
                              SliverToBoxAdapter(
                                child: Padding(
                                  padding: const EdgeInsets.fromLTRB(
                                      20.0, 8.0, 20.0, 8.0),
                                  child: Text(
                                    hasPinned ? 'Otras Notas' : 'Notas',
                                    style: theme.bodyMedium.override(
                                      font: GoogleFonts.outfit(
                                          fontWeight: FontWeight.bold),
                                      color: theme.primaryText,
                                      fontSize: 16.0,
                                    ),
                                  ),
                                ),
                              ),

                            // Notes Grid / List
                            if (_filteredNotes.isEmpty)
                              SliverFillRemaining(
                                hasScrollBody: false,
                                child: Center(
                                  child: Padding(
                                    padding: const EdgeInsets.all(40.0),
                                    child: Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        Lottie.network(
                                          'https://dimg.dreamflow.cloud/v1/lottie/lightbulb+glowing+or+notebook+animation',
                                          width: 120.0,
                                          height: 120.0,
                                          fit: BoxFit.contain,
                                          errorBuilder:
                                              (context, error, stackTrace) =>
                                                  const Icon(
                                            Icons.description_outlined,
                                            size: 80.0,
                                            color: Colors.grey,
                                          ),
                                        ),
                                        const SizedBox(height: 16.0),
                                        Text(
                                          'No se encontraron notas',
                                          style: theme.headlineSmall.override(
                                            font: GoogleFonts.outfit(
                                                fontWeight: FontWeight.bold),
                                            color: theme.primaryText,
                                            fontSize: 18.0,
                                          ),
                                        ),
                                        const SizedBox(height: 8.0),
                                        Text(
                                          _model.searchTextController!.text
                                                  .isNotEmpty
                                              ? 'Intenta buscar con otros términos o materias.'
                                              : 'Toca el botón "+" para crear tus apuntes escolares.',
                                          textAlign: TextAlign.center,
                                          style: theme.bodyMedium.override(
                                            font: GoogleFonts.outfit(),
                                            color: theme.secondaryText,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              )
                            else
                              SliverPadding(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 16.0),
                                sliver: SliverGrid(
                                  gridDelegate:
                                      const SliverGridDelegateWithMaxCrossAxisExtent(
                                    maxCrossAxisExtent: 220.0,
                                    mainAxisSpacing: 12.0,
                                    crossAxisSpacing: 12.0,
                                    childAspectRatio: 0.85,
                                  ),
                                  delegate: SliverChildBuilderDelegate(
                                    (context, index) {
                                      final note = _filteredNotes[index];
                                      return _buildNormalNoteCard(note);
                                    },
                                    childCount: _filteredNotes.length,
                                  ),
                                ),
                              ),
                            const SliverToBoxAdapter(
                                child: SizedBox(height: 80.0)),
                          ],
                        ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Pinned Note Horizontal Card
  Widget _buildPinnedNoteCard(NotesRow note) {
    final catColor = _getCategoryColor(note.category);
    final dateStr = note.createdAt != null
        ? DateFormat('dd MMM', 'es').format(note.createdAt!)
        : '';

    return Container(
      width: 200.0,
      margin: const EdgeInsets.symmetric(horizontal: 6.0, vertical: 4.0),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            catColor.withValues(alpha: 0.85),
            catColor.withValues(alpha: 0.6),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20.0),
        boxShadow: [
          BoxShadow(
            blurRadius: 6.0,
            color: catColor.withValues(alpha: 0.3),
            offset: const Offset(0.0, 3.0),
          )
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(20.0),
          onTap: () async {
            final result = await Navigator.of(context).push(
              MaterialPageRoute(
                  builder: (context) => NoteEditorWidget(noteRow: note)),
            );
            if (result == true) {
              _refreshNotes();
            }
          },
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8.0, vertical: 4.0),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.2),
                        borderRadius: BorderRadius.circular(8.0),
                      ),
                      child: Text(
                        note.category ?? 'General',
                        style: GoogleFonts.outfit(
                          color: Colors.white,
                          fontSize: 10.0,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    Row(
                      children: [
                        GestureDetector(
                          onTap: () => _toggleFavorite(note),
                          child: Icon(
                            note.isFavorite == true
                                ? Icons.favorite_rounded
                                : Icons.favorite_outline_rounded,
                            color: Colors.white,
                            size: 18.0,
                          ),
                        ),
                        const SizedBox(width: 8.0),
                        GestureDetector(
                          onTap: () => _togglePin(note),
                          child: const Icon(
                            Icons.push_pin_rounded,
                            color: Colors.white,
                            size: 18.0,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 12.0),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        note.title,
                        style: GoogleFonts.outfit(
                          color: Colors.white,
                          fontSize: 15.0,
                          fontWeight: FontWeight.bold,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 4.0),
                      Expanded(
                        child: Text(
                          note.content ?? '',
                          style: GoogleFonts.outfit(
                            color: Colors.white.withValues(alpha: 0.9),
                            fontSize: 12.0,
                          ),
                          maxLines: 3,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      dateStr,
                      style: GoogleFonts.outfit(
                        color: Colors.white.withValues(alpha: 0.7),
                        fontSize: 10.0,
                      ),
                    ),
                    GestureDetector(
                      onTap: () => _toggleArchive(note),
                      child: Icon(
                        Icons.archive_outlined,
                        color: Colors.white.withValues(alpha: 0.8),
                        size: 16.0,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    ).animate().fade(duration: 200.ms).scale(begin: const Offset(0.95, 0.95));
  }

  // Normal Grid Note Card
  Widget _buildNormalNoteCard(NotesRow note) {
    final theme = FlutterFlowTheme.of(context);
    final catColor = _getCategoryColor(note.category);
    final dateStr = note.createdAt != null
        ? DateFormat('dd MMM, yyyy', 'es').format(note.createdAt!)
        : '';

    return Container(
      decoration: BoxDecoration(
        color: theme.secondaryBackground,
        borderRadius: BorderRadius.circular(16.0),
        border: Border.all(color: theme.alternate, width: 1.0),
        boxShadow: [
          BoxShadow(
            blurRadius: 3.0,
            color: Colors.black.withValues(alpha: 0.02),
            offset: const Offset(0.0, 2.0),
          )
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16.0),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: () async {
              final result = await Navigator.of(context).push(
                MaterialPageRoute(
                    builder: (context) => NoteEditorWidget(noteRow: note)),
              );
              if (result == true) {
                _refreshNotes();
              }
            },
            child: Stack(
              children: [
                // Top Color Bar matching the Category
                Positioned(
                  top: 0,
                  left: 0,
                  right: 0,
                  height: 4.0,
                  child: Container(color: catColor),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(12.0, 16.0, 12.0, 12.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Header Row (Category and Toggles)
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Text(
                              note.category ?? 'General',
                              style: GoogleFonts.outfit(
                                color: catColor,
                                fontSize: 10.0,
                                fontWeight: FontWeight.bold,
                              ),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          GestureDetector(
                            onTap: () => _toggleFavorite(note),
                            child: Icon(
                              note.isFavorite == true
                                  ? Icons.favorite_rounded
                                  : Icons.favorite_outline_rounded,
                              color: note.isFavorite == true
                                  ? Colors.redAccent
                                  : theme.secondaryText,
                              size: 16.0,
                            ),
                          ),
                          const SizedBox(width: 6.0),
                          GestureDetector(
                            onTap: () => _togglePin(note),
                            child: Icon(
                              note.isPinned == true
                                  ? Icons.push_pin_rounded
                                  : Icons.push_pin_outlined,
                              color: note.isPinned == true
                                  ? Colors.amber
                                  : theme.secondaryText,
                              size: 16.0,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8.0),
                      // Title
                      Text(
                        note.title,
                        style: theme.bodyLarge.override(
                          font: GoogleFonts.outfit(fontWeight: FontWeight.bold),
                          color: theme.primaryText,
                          fontSize: 14.0,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 4.0),
                      // Content Preview
                      Expanded(
                        child: Text(
                          note.content ?? '',
                          style: theme.bodyMedium.override(
                            font: GoogleFonts.outfit(),
                            color: theme.secondaryText,
                            fontSize: 12.0,
                          ),
                          maxLines: 3,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      const SizedBox(height: 8.0),
                      // Footer (Date & Actions)
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            dateStr,
                            style: GoogleFonts.outfit(
                              color: theme.secondaryText,
                              fontSize: 9.0,
                            ),
                          ),
                          Row(
                            children: [
                              GestureDetector(
                                onTap: () => _toggleArchive(note),
                                child: Icon(
                                  Icons.archive_outlined,
                                  color: theme.secondaryText,
                                  size: 14.0,
                                ),
                              ),
                              const SizedBox(width: 8.0),
                              GestureDetector(
                                onTap: () => _deleteNote(note),
                                child: const Icon(
                                  Icons.delete_outline_rounded,
                                  color: Colors.redAccent,
                                  size: 14.0,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    ).animate().fade(duration: 150.ms);
  }
}
