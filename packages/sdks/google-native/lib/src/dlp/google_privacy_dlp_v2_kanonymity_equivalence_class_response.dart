// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_privacy_dlp_v2_value_response.dart';

/// The set of columns' values that share the same ldiversity value
class const GooglePrivacyDlpV2KAnonymityEquivalenceClassResponse({
  /// Size of the equivalence class, for example number of rows with the above set of values.
  required final pulumi.Input<String> equivalenceClassSize,

  /// Set of values defining the equivalence class. One value per quasi-identifier column in the original KAnonymity metric message. The order is always the same as the original request.
  required final pulumi.Input<List<GooglePrivacyDlpV2ValueResponse>>
  quasiIdsValues,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'equivalenceClassSize': equivalenceClassSize,
      'quasiIdsValues':
          pulumi.Input.mapInputValue<
            List<GooglePrivacyDlpV2ValueResponse>,
            List<Map<String, dynamic>>
          >(
            quasiIdsValues,
            (value) =>
                pulumi.Input.encodeList<
                  GooglePrivacyDlpV2ValueResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      equivalenceClassSize: pulumi.decodeInput(
        map['equivalenceClassSize'],
        pulumi.decodeString,
      ),
      quasiIdsValues: pulumi.decodeInput(
        map['quasiIdsValues'],
        (value) => pulumi.decodeObjectList(
          value,
          GooglePrivacyDlpV2ValueResponse.fromMap,
        ),
      ),
    );
  }
}
