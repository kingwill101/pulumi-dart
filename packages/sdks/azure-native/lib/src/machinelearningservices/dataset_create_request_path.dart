// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'dataset_create_request_data_path.dart';

class const DatasetCreateRequestPath({
  final pulumi.Input<DatasetCreateRequestDataPath?>? dataPath,

  /// The Http URL.
  final pulumi.Input<String?>? httpUrl,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataPath':
          ?pulumi.Input.mapOptionalInputValue<
            DatasetCreateRequestDataPath,
            Map<String, dynamic>
          >(dataPath, (value) => value.toMap()),
      'httpUrl': ?httpUrl,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataPath: pulumi.decodeOptionalObjectInput(
        map['dataPath'],
        DatasetCreateRequestDataPath.fromMap,
      ),
      httpUrl: pulumi.decodeOptionalInput(map['httpUrl'], pulumi.decodeString),
    );
  }
}
