// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'stream_source_config_mongodb_source_config_exclude_objects_database.dart';

class const StreamSourceConfigMongodbSourceConfigExcludeObjects({
  /// MongoDB databases in the cluster.
  /// Structure is documented below.
  final pulumi.Input<
    List<StreamSourceConfigMongodbSourceConfigExcludeObjectsDatabase>?
  >?
  databases,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'databases':
          ?pulumi.Input.mapOptionalInputValue<
            List<StreamSourceConfigMongodbSourceConfigExcludeObjectsDatabase>,
            List<Map<String, dynamic>>
          >(
            databases,
            (value) =>
                pulumi.Input.encodeList<
                  StreamSourceConfigMongodbSourceConfigExcludeObjectsDatabase,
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
          StreamSourceConfigMongodbSourceConfigExcludeObjectsDatabase.fromMap,
        ),
      ),
    );
  }
}
