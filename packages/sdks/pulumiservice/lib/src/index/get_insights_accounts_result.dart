// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'insights_account_state.dart';

/// Result data returned by getInsightsAccounts.
class const GetInsightsAccountsResult({
  final List<InsightsAccountState>? accounts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accounts': ?switch (accounts) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<InsightsAccountState, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accounts: pulumi.decodeOptional(
        map['accounts'],
        (value) => pulumi.decodeObjectList(value, InsightsAccountState.fromMap),
      ),
    );
  }
}
