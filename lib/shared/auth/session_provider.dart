import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class SessionUser {

  final String id;
  final String name;
  final String? profilePicture;

  const new({
    required this.id,
    required this.name,
    this.profilePicture,
  });
}

enum SessionStatus {
  loading,
  authenticated,
  unauthenticated,
}

class SessionState {
  
  final SessionUser? user;
  final SessionStatus status;
  
  const new({
    required this.status,
    this.user,
  });

  bool get isLoading => status == SessionStatus.loading;
  bool get isAuthenticated => status == SessionStatus.authenticated && user != null;
}

class SessionNotifier extends Notifier<SessionState> {

  @override
  SessionState build() => SessionState(status: SessionStatus.loading);

  void setSessionUser(SessionUser user) => state = SessionState(status: SessionStatus.authenticated, user: user);
  void clearSessionUser() => state = SessionState(status: SessionStatus.unauthenticated);
}

final sessionProvider = NotifierProvider<SessionNotifier, SessionState>(SessionNotifier.new);