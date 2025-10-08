// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mi_tercera_chamba/main.dart';
import 'package:mi_tercera_chamba/src/app_state.dart';
import 'package:provider/provider.dart';
import 'package:googleapis/youtube/v3.dart' as youtube;
import 'package:network_image_mock/network_image_mock.dart';

class MockFlutterDevPlaylists extends ChangeNotifier implements FlutterDevPlaylists {
  MockFlutterDevPlaylists() {
    loadPlaylists();
  }

  @override
  List<youtube.Playlist> playlists = [];

  @override
  bool get isLoading => _isLoading;
  bool _isLoading = true;

  @override
  String? get error => _error;
  String? _error;

  @override
  Future<void> loadPlaylists() async {
    _isLoading = true;
    notifyListeners();
    await Future.delayed(const Duration(milliseconds: 500));
    playlists = [
      youtube.Playlist(
        id: '1',
        snippet: youtube.PlaylistSnippet(
          title: 'Playlist 1',
          description: 'Description 1',
          thumbnails: youtube.ThumbnailDetails(
            default_: youtube.Thumbnail(
              url: 'https://via.placeholder.com/150',
            ),
          ),
        ),
      ),
    ];
    _isLoading = false;
    notifyListeners();
  }

  @override
  String get flutterDevAccountId => 'UCwXdFgeE9KYzlDdR7TG9cMw';

  @override
  String get youTubeApiKey => 'AIzaSyA4vsFEn-0CScVidlmUmOESInZWjCx5Acg';

  @override
  void addListener(VoidCallback listener) {
    super.addListener(listener);
  }

  @override
  void removeListener(VoidCallback listener) {
    super.removeListener(listener);
  }

  @override
  void notifyListeners() {
    super.notifyListeners();
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  bool get hasListeners => super.hasListeners;

  @override
  List<youtube.PlaylistItem> playlistItems({required String playlistId}) {
    return [];
  }
}

void main() {
  testWidgets('App starts and displays playlists', (WidgetTester tester) async {
    mockNetworkImagesFor(() async {
      // Build our app and trigger a frame.
      await tester.pumpWidget(
        ChangeNotifierProvider<FlutterDevPlaylists>(
          create: (_) => MockFlutterDevPlaylists(),
          child: const PlaylistsApp(),
        ),
      );

      // The app starts with a circular progress indicator.
      expect(find.byType(CircularProgressIndicator), findsOneWidget);

      // Wait for the playlists to load.
      await tester.pumpAndSettle();

      // Once the api call has finished, the playlists are displayed.
      expect(find.byType(ListView), findsOneWidget);
      expect(find.text('Playlist 1'), findsOneWidget);
    });
  });
}