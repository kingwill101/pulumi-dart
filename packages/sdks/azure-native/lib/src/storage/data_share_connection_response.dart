// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The connection details for Data Share source
class const DataShareConnectionResponse({
  /// The URI of the backing DataShare. Must be in the format: azds://&lt;region&gt;:&lt;DataShareName&gt;:&lt;DataShareIdentifier&gt;
  required final pulumi.Input<String> dataShareUri,

  /// The connection type for bucket connection in storage connector.
  /// Expected value is 'DataShare'.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'dataShareUri': dataShareUri, 'type': type};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataShareUri: pulumi.decodeInput(
        map['dataShareUri'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
