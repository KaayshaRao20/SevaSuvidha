import 'package:flutter_riverpod/flutter_riverpod.dart';

class ConstituencyState {
  final String? state;
  final String? constituency;

  const ConstituencyState({this.state, this.constituency});

  ConstituencyState copyWith({String? state, String? constituency}) {
    return ConstituencyState(
      state: state ?? this.state,
      constituency: constituency ?? this.constituency,
    );
  }

  bool get isOnboarded => state != null && constituency != null;
}

class ConstituencyNotifier extends Notifier<ConstituencyState> {
  @override
  ConstituencyState build() {
    return const ConstituencyState();
  }

  void setConstituency(String stateName, String constituencyName) {
    state = ConstituencyState(state: stateName, constituency: constituencyName);
  }

  void clear() {
    state = const ConstituencyState();
  }
}

final constituencyProvider = NotifierProvider<ConstituencyNotifier, ConstituencyState>(() {
  return ConstituencyNotifier();
});
