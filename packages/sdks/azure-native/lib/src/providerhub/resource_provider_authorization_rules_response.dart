// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'async_operation_polling_rules_response.dart';

class const ResourceProviderAuthorizationRulesResponse({
  /// The async operation polling rules.
  final pulumi.Input<AsyncOperationPollingRulesResponse?>?
  asyncOperationPollingRules,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'asyncOperationPollingRules':
          ?pulumi.Input.mapOptionalInputValue<
            AsyncOperationPollingRulesResponse,
            Map<String, dynamic>
          >(asyncOperationPollingRules, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      asyncOperationPollingRules: pulumi.decodeOptionalObjectInput(
        map['asyncOperationPollingRules'],
        AsyncOperationPollingRulesResponse.fromMap,
      ),
    );
  }
}
