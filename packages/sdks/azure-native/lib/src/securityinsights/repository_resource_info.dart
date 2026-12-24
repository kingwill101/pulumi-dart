// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'webhook.dart';

/// Resources created in user's repository for the source-control.
class const RepositoryResourceInfo({
  /// The webhook object created for the source-control.
  final pulumi.Input<Webhook?>? webhook,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'webhook':
          ?pulumi.Input.mapOptionalInputValue<Webhook, Map<String, dynamic>>(
            webhook,
            (value) => value.toMap(),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      webhook: pulumi.decodeOptionalObjectInput(
        map['webhook'],
        Webhook.fromMap,
      ),
    );
  }
}
