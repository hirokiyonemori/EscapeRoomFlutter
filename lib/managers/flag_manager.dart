class FlagManager {
  static final Set<String> _activeFlags = <String>{};
  static final Set<String> _completedFlags = <String>{};

  // フラグをアクティブにする
  static void activateFlag(String flag) {
    _activeFlags.add(flag);
    print('Flag activated: $flag');
  }

  // フラグを完了にする
  static void completeFlag(String flag) {
    _completedFlags.add(flag);
    _activeFlags.remove(flag);
    print('Flag completed: $flag');
  }

  // フラグがアクティブかチェック
  static bool isFlagActive(String flag) {
    return _activeFlags.contains(flag);
  }

  // フラグが完了済みかチェック
  static bool isFlagCompleted(String flag) {
    return _completedFlags.contains(flag);
  }

  // フラグをリセット
  static void resetFlag(String flag) {
    _activeFlags.remove(flag);
    _completedFlags.remove(flag);
    print('Flag reset: $flag');
  }

  // すべてのフラグをリセット
  static void resetAllFlags() {
    _activeFlags.clear();
    _completedFlags.clear();
    print('All flags reset');
  }

  // アクティブなフラグ一覧を取得
  static Set<String> get activeFlags => Set.from(_activeFlags);

  // 完了済みフラグ一覧を取得
  static Set<String> get completedFlags => Set.from(_completedFlags);

  // フラグの状態を取得
  static String getFlagStatus(String flag) {
    if (isFlagCompleted(flag)) return 'completed';
    if (isFlagActive(flag)) return 'active';
    return 'inactive';
  }
}

