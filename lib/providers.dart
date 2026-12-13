import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'user.dart';

final userProvider = StateNotifierProvider<UserNotifier, User>(
  (ref) => UserNotifier(const User(name: '', age: 0)),
);
