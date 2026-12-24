// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_zero_trust_dlp_custom_profile_context_awareness_skip.dart';

class const GetZeroTrustDlpCustomProfileContextAwareness({
  /// If true, scan the context of predefined entries to only return matches surrounded by keywords.
  required final pulumi.Input<bool> enabled,

  /// Content types to exclude from context analysis and return all matches.
  required final pulumi.Input<GetZeroTrustDlpCustomProfileContextAwarenessSkip>
  skip,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': enabled,
      'skip':
          pulumi.Input.mapInputValue<
            GetZeroTrustDlpCustomProfileContextAwarenessSkip,
            Map<String, dynamic>
          >(skip, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      skip: pulumi.decodeObjectInput(
        map['skip'],
        GetZeroTrustDlpCustomProfileContextAwarenessSkip.fromMap,
      ),
    );
  }
}
