// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ApplicationDataSource({
  /// ARN of the OpenSearch domain or collection. Must be between 20 and 2048 characters.
  final pulumi.Input<String?>? dataSourceArn,

  /// Detailed description of the data source. Must be at most 1000 characters and contain only alphanumeric characters, underscores, spaces, and the following special characters: `@#%*+=:?./!-`.
  final pulumi.Input<String?>? dataSourceDescription,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataSourceArn': ?dataSourceArn,
      'dataSourceDescription': ?dataSourceDescription,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataSourceArn: pulumi.decodeOptionalInput(
        map['dataSourceArn'],
        pulumi.decodeString,
      ),
      dataSourceDescription: pulumi.decodeOptionalInput(
        map['dataSourceDescription'],
        pulumi.decodeString,
      ),
    );
  }
}
