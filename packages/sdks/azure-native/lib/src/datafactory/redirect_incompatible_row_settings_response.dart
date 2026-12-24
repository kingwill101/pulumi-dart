// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Redirect incompatible row settings
class const RedirectIncompatibleRowSettingsResponse({
  /// Name of the Azure Storage, Storage SAS, or Azure Data Lake Store linked service used for redirecting incompatible row. Must be specified if redirectIncompatibleRowSettings is specified. Type: string (or Expression with resultType string).
  required final pulumi.Input<dynamic> linkedServiceName,

  /// The path for storing the redirect incompatible row data. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? path,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'linkedServiceName': linkedServiceName,
      'path': ?path,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      linkedServiceName: pulumi.decodeInput(
        map['linkedServiceName'],
        (value) => value,
      ),
      path: pulumi.decodeOptionalInput(map['path'], (value) => value),
    );
  }
}
