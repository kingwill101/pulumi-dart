// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'standard_app_version_deployment_file.dart';
import 'standard_app_version_deployment_zip.dart';

class const StandardAppVersionDeployment({
  /// Manifest of the files stored in Google Cloud Storage that are included as part of this version.
  /// All files must be readable using the credentials supplied with this call.
  /// Structure is documented below.
  final pulumi.Input<List<StandardAppVersionDeploymentFile>?>? files,

  /// Zip File
  /// Structure is documented below.
  final pulumi.Input<StandardAppVersionDeploymentZip?>? zip,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'files':
          ?pulumi.Input.mapOptionalInputValue<
            List<StandardAppVersionDeploymentFile>,
            List<Map<String, dynamic>>
          >(
            files,
            (value) =>
                pulumi.Input.encodeList<
                  StandardAppVersionDeploymentFile,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'zip':
          ?pulumi.Input.mapOptionalInputValue<
            StandardAppVersionDeploymentZip,
            Map<String, dynamic>
          >(zip, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      files: pulumi.decodeOptionalInput(
        map['files'],
        (value) => pulumi.decodeObjectList(
          value,
          StandardAppVersionDeploymentFile.fromMap,
        ),
      ),
      zip: pulumi.decodeOptionalObjectInput(
        map['zip'],
        StandardAppVersionDeploymentZip.fromMap,
      ),
    );
  }
}
