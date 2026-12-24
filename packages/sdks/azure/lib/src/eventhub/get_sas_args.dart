// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_eventhub_get_sas_get_sas_args_doc}
/// Arguments for getSas.
/// {@endtemplate}
/// {@macro pulumi_eventhub_get_sas_get_sas_args_doc}
class const GetSasArgs({
  /// The connection string for the Event Hub to which this SAS applies.
  required final pulumi.Input<String> connectionString,

  /// The expiration time and date of this SAS. Must be a valid ISO-8601 format time/date string.
  required final pulumi.Input<String> expiry,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connectionString': connectionString,
      'expiry': expiry,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connectionString: pulumi.decodeInput(
        map['connectionString'],
        pulumi.decodeString,
      ),
      expiry: pulumi.decodeInput(map['expiry'], pulumi.decodeString),
    );
  }
}
