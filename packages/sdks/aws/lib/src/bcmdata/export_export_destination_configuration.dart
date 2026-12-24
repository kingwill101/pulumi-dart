// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'export_export_destination_configuration_s3_destination.dart';

class const ExportExportDestinationConfiguration({
  /// Object that describes the destination of the data exports file. See the `s3Destination` block below.
  final pulumi.Input<List<ExportExportDestinationConfigurationS3Destination>?>?
  s3Destinations,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      's3Destinations':
          ?pulumi.Input.mapOptionalInputValue<
            List<ExportExportDestinationConfigurationS3Destination>,
            List<Map<String, dynamic>>
          >(
            s3Destinations,
            (value) =>
                pulumi.Input.encodeList<
                  ExportExportDestinationConfigurationS3Destination,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      s3Destinations: pulumi.decodeOptionalInput(
        map['s3Destinations'],
        (value) => pulumi.decodeObjectList(
          value,
          ExportExportDestinationConfigurationS3Destination.fromMap,
        ),
      ),
    );
  }
}
