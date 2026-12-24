// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'extension_chain_extension_response.dart';
import 'extension_chain_match_condition_response.dart';

/// A single extension chain wrapper that contains the match conditions and extensions to execute.
class const ExtensionChainResponse({
  /// A set of extensions to execute for the matching request. At least one extension is required. Up to 3 extensions can be defined for each extension chain for `LbTrafficExtension` resource. `LbRouteExtension` chains are limited to 1 extension per extension chain.
  required final pulumi.Input<List<ExtensionChainExtensionResponse>> extensions,

  /// Conditions under which this chain is invoked for a request.
  required final pulumi.Input<ExtensionChainMatchConditionResponse>
  matchCondition,

  /// The name for this extension chain. The name is logged as part of the HTTP request logs. The name must conform with RFC-1034, is restricted to lower-cased letters, numbers and hyphens, and can have a maximum length of 63 characters. Additionally, the first character must be a letter and the last a letter or a number.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'extensions':
          pulumi.Input.mapInputValue<
            List<ExtensionChainExtensionResponse>,
            List<Map<String, dynamic>>
          >(
            extensions,
            (value) =>
                pulumi.Input.encodeList<
                  ExtensionChainExtensionResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'matchCondition':
          pulumi.Input.mapInputValue<
            ExtensionChainMatchConditionResponse,
            Map<String, dynamic>
          >(matchCondition, (value) => value.toMap()),
      'name': name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      extensions: pulumi.decodeInput(
        map['extensions'],
        (value) => pulumi.decodeObjectList(
          value,
          ExtensionChainExtensionResponse.fromMap,
        ),
      ),
      matchCondition: pulumi.decodeObjectInput(
        map['matchCondition'],
        ExtensionChainMatchConditionResponse.fromMap,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
