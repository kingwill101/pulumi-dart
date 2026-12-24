// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Message for specifying a window around a finding to apply a detection rule.
class const GooglePrivacyDlpV2ProximityResponse({
  /// Number of characters after the finding to consider.
  required final pulumi.Input<int> windowAfter,

  /// Number of characters before the finding to consider. For tabular data, if you want to modify the likelihood of an entire column of findngs, set this to 1. For more information, see [Hotword example: Set the match likelihood of a table column] (https://cloud.google.com/dlp/docs/creating-custom-infotypes-likelihood#match-column-values).
  required final pulumi.Input<int> windowBefore,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'windowAfter': windowAfter,
      'windowBefore': windowBefore,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      windowAfter: pulumi.decodeInput(map['windowAfter'], pulumi.decodeInt),
      windowBefore: pulumi.decodeInput(map['windowBefore'], pulumi.decodeInt),
    );
  }
}
