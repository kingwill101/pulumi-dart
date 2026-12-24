// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'stream_source_config_mongodb_source_config_include_objects_database.dart';

class const StreamSourceConfigMongodbSourceConfigIncludeObjects({
  /// MongoDB databases in the cluster.
  /// Structure is documented below.
  final pulumi.Input<
    List<StreamSourceConfigMongodbSourceConfigIncludeObjectsDatabase>?
  >?
  databases,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'databases':
          ?pulumi.Input.mapOptionalInputValue<
            List<StreamSourceConfigMongodbSourceConfigIncludeObjectsDatabase>,
            List<Map<String, dynamic>>
          >(
            databases,
            (value) =>
                pulumi.Input.encodeList<
                  StreamSourceConfigMongodbSourceConfigIncludeObjectsDatabase,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      databases: pulumi.decodeOptionalInput(
        map['databases'],
        (value) => pulumi.decodeObjectList(
          value,
          StreamSourceConfigMongodbSourceConfigIncludeObjectsDatabase.fromMap,
        ),
      ),
    );
  }
}
