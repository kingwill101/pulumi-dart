// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FunctionAppSlotConnectionString({
  /// The name of the Connection String.
  required final pulumi.Input<String> name,

  /// The type of the Connection String. Possible values are `APIHub`, `Custom`, `DocDb`, `EventHub`, `MySQL`, `NotificationHub`, `PostgreSQL`, `RedisCache`, `ServiceBus`, `SQLAzure` and `SQLServer`.
  required final pulumi.Input<String> type,

  /// The value for the Connection String.
  required final pulumi.Input<String> value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'name': name, 'type': type, 'value': value};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      value: pulumi.decodeInput(map['value'], pulumi.decodeString),
    );
  }
}
