// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Message representing a set of files in Cloud Storage.
class const GooglePrivacyDlpV2CloudStorageFileSetResponse({
  /// The url, in the format `gs:///`. Trailing wildcard in the path is allowed.
  required final pulumi.Input<String> url,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'url': url};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(url: pulumi.decodeInput(map['url'], pulumi.decodeString));
  }
}
