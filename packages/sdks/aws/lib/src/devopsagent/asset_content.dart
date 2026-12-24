// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'asset_content_file.dart';
import 'asset_content_source_url.dart';
import 'asset_content_zip.dart';

class const AssetContent({
  /// Single file to add or replace. See `file` Block below.
  final pulumi.Input<AssetContentFile?>? file,

  /// Source URL to import. See `sourceUrl` Block below.
  final pulumi.Input<AssetContentSourceUrl?>? sourceUrl,

  /// ZIP archive containing asset files. See `zip` Block below.
  final pulumi.Input<AssetContentZip?>? zip,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'file':
          ?pulumi.Input.mapOptionalInputValue<
            AssetContentFile,
            Map<String, dynamic>
          >(file, (value) => value.toMap()),
      'sourceUrl':
          ?pulumi.Input.mapOptionalInputValue<
            AssetContentSourceUrl,
            Map<String, dynamic>
          >(sourceUrl, (value) => value.toMap()),
      'zip':
          ?pulumi.Input.mapOptionalInputValue<
            AssetContentZip,
            Map<String, dynamic>
          >(zip, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      file: pulumi.decodeOptionalObjectInput(
        map['file'],
        AssetContentFile.fromMap,
      ),
      sourceUrl: pulumi.decodeOptionalObjectInput(
        map['sourceUrl'],
        AssetContentSourceUrl.fromMap,
      ),
      zip: pulumi.decodeOptionalObjectInput(
        map['zip'],
        AssetContentZip.fromMap,
      ),
    );
  }
}
