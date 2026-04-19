import 'dart:async';
import 'package:flutter/foundation.dart';

/// IMPORTANT: Background Task Service
/// 
/// This service runs on a separate thread using Isolate when possible.
/// It handles background operations such as:
/// - Cache cleanup
/// - Analytics syncing
/// - Data prefetching
/// - Periodic data synchronization
/// 
/// IMPORTANT: This task runs on another thread using Isolate.compute() 
/// to prevent blocking the main UI thread. This is critical for maintaining
/// smooth user experience during heavy operations.
class BackgroundTaskService {
  static final BackgroundTaskService _instance = BackgroundTaskService._internal();
  factory BackgroundTaskService() => _instance;
  BackgroundTaskService._internal();

  Timer? _periodicTimer;
  bool _isRunning = false;

  /// Check if background service is running
  bool get isRunning => _isRunning;

  /// Start periodic background task
  /// 
  /// IMPORTANT: This runs heavy operations on a separate thread using Isolate
  /// to avoid blocking the UI. The task runs every 5 minutes by default.
  void startPeriodicTask({Duration interval = const Duration(minutes: 5)}) {
    if (_isRunning) {
      print('[BackgroundTaskService] Service already running');
      return;
    }

    _isRunning = true;
    _periodicTimer = Timer.periodic(interval, (_) {
      _executeBackgroundTask();
    });

    print('[BackgroundTaskService] Periodic task started');
    
    // Execute immediately on start
    _executeBackgroundTask();
  }

  /// Stop periodic background task
  void stopPeriodicTask() {
    _periodicTimer?.cancel();
    _periodicTimer = null;
    _isRunning = false;
    print('[BackgroundTaskService] Periodic task stopped');
  }

  /// Execute background task on separate thread
  /// 
  /// IMPORTANT: Using Isolate.compute() to run on another thread when possible.
  /// This ensures heavy operations don't block the main UI thread.
  Future<void> _executeBackgroundTask() async {
    try {
      // IMPORTANT: Running on another thread using Isolate.compute()
      await compute(_backgroundWorker, 'background_task_data');
      print('[BackgroundTaskService] Background task completed');
    } catch (e) {
      print('[BackgroundTaskService] Background task error: $e');
    }
  }

  /// One-time background task execution
  /// 
  /// IMPORTANT: Runs on separate thread using Isolate.compute()
  Future<void> executeOneTimeTask() async {
    try {
      // IMPORTANT: Running on another thread using Isolate.compute()
      final result = await compute(_backgroundWorker, 'one_time_task_data');
      print('[BackgroundTaskService] One-time task result: $result');
    } catch (e) {
      print('[BackgroundTaskService] One-time task error: $e');
    }
  }

  /// Background worker function
  /// 
  /// This function runs on a separate Isolate (thread).
  /// All heavy operations should be placed here.
  static String _backgroundWorker(String data) {
    print('[BackgroundWorker] Starting background work on isolate...');
    
    // Simulate heavy operations
    _performCacheCleanup();
    _syncAnalyticsData();
    _prefetchData();
    
    print('[BackgroundWorker] Background work completed');
    return 'completed_${DateTime.now().toIso8601String()}';
  }

  /// Perform cache cleanup
  /// 
  /// IMPORTANT: This runs on a separate thread to avoid UI jank
  static void _performCacheCleanup() {
    print('[BackgroundWorker] Performing cache cleanup...');
    // Simulate cache cleanup
    for (int i = 0; i < 100; i++) {
      // Cleanup logic
    }
    print('[BackgroundWorker] Cache cleanup completed');
  }

  /// Sync analytics data
  /// 
  /// IMPORTANT: This runs on a separate thread to avoid blocking user interactions
  static void _syncAnalyticsData() {
    print('[BackgroundWorker] Syncing analytics data...');
    // Simulate analytics sync
    for (int i = 0; i < 50; i++) {
      // Analytics sync logic
    }
    print('[BackgroundWorker] Analytics sync completed');
  }

  /// Prefetch data for better user experience
  /// 
  /// IMPORTANT: This runs on a separate thread to preload data
  static void _prefetchData() {
    print('[BackgroundWorker] Prefetching data...');
    // Simulate data prefetch
    for (int i = 0; i < 200; i++) {
      // Prefetch logic
    }
    print('[BackgroundWorker] Data prefetch completed');
  }

  /// Dispose and cleanup
  void dispose() {
    stopPeriodicTask();
  }
}
