// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const LbTrafficExtensionExtensionChainExtension({
  /// The :authority header in the gRPC request sent from Envoy to the extension service.
  final pulumi.Input<String?>? authority,

  /// Determines how the proxy behaves if the call to the extension fails or times out.
  /// When set to TRUE, request or response processing continues without error.
  /// Any subsequent extensions in the extension chain are also executed.
  /// When set to FALSE: * If response headers have not been delivered to the downstream client,
  /// a generic 500 error is returned to the client. The error response can be tailored by
  /// configuring a custom error response in the load balancer.
  final pulumi.Input<bool?>? failOpen,

  /// List of the Envoy attributes to forward to the extension server. The attributes
  /// provided here are included as part of the `ProcessingRequest.attributes` field
  /// (of type `map`), where the keys are the attribute names. Refer to the
  /// [documentation](https://docs.cloud.google.com/service-extensions/docs/attributes)
  /// for the names of attributes that can be forwarded. If omitted, no attributes
  /// are sent. Each element is a string indicating the attribute name.
  final pulumi.Input<List<String>?>? forwardAttributes,

  /// List of the HTTP headers to forward to the extension (from the client or backend).
  /// If omitted, all headers are sent. Each element is a string indicating the header name.
  final pulumi.Input<List<String>?>? forwardHeaders,

  /// Metadata associated with the extension. This field is used to pass metadata to the extension service.
  /// You can set up key value pairs for metadata as you like and need.
  /// f.e. {"key": "value", "key2": "value2"}.
  final pulumi.Input<Map<String, String>?>? metadata,

  /// The name for this extension. The name is logged as part of the HTTP request logs.
  /// The name must conform with RFC-1034, is restricted to lower-cased letters, numbers and hyphens,
  /// and can have a maximum length of 63 characters. Additionally, the first character must be a letter
  /// and the last a letter or a number.
  required final pulumi.Input<String> name,

  /// When set to `TRUE`, enables `observabilityMode` on the `extProc` filter.
  /// This makes `extProc` calls asynchronous. Envoy doesn't check for the response from `extProc` calls.
  /// For more information about the filter, see: https://www.envoyproxy.io/docs/envoy/v1.32.3/api-v3/extensions/filters/http/ext_proc/v3/ext_proc.proto
  /// This field is helpful when you want to try out the extension in async log-only mode.
  /// Supported by regional `LbTrafficExtension` and `LbRouteExtension` resources.
  /// Only `STREAMED` (default) body processing mode is supported.
  final pulumi.Input<bool?>? observabilityMode,

  /// The reference to the service that runs the extension.
  /// * To configure a callout extension, service must be a fully-qualified reference to a backend service.
  /// * To configure a plugin extension, service must be a reference to a WasmPlugin resource.
  required final pulumi.Input<String> service,

  /// A set of events during request or response processing for which this extension is called.
  /// This field is required for the LbTrafficExtension resource. It's not relevant for the LbRouteExtension
  /// resource. Possible values:`EVENT_TYPE_UNSPECIFIED`, `REQUEST_HEADERS`, `REQUEST_BODY`, `RESPONSE_HEADERS`,
  /// `RESPONSE_BODY`, `RESPONSE_BODY` and `RESPONSE_BODY`.
  final pulumi.Input<List<String>?>? supportedEvents,

  /// Specifies the timeout for each individual message on the stream. The timeout must be between 10-1000 milliseconds.
  /// A duration in seconds with up to nine fractional digits, ending with 's'. Example: "3.5s".
  final pulumi.Input<String?>? timeout,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authority': ?authority,
      'failOpen': ?failOpen,
      'forwardAttributes': ?forwardAttributes,
      'forwardHeaders': ?forwardHeaders,
      'metadata': ?metadata,
      'name': name,
      'observabilityMode': ?observabilityMode,
      'service': service,
      'supportedEvents': ?supportedEvents,
      'timeout': ?timeout,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authority: pulumi.decodeOptionalInput(
        map['authority'],
        pulumi.decodeString,
      ),
      failOpen: pulumi.decodeOptionalInput(map['failOpen'], pulumi.decodeBool),
      forwardAttributes: pulumi.decodeOptionalInput(
        map['forwardAttributes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      forwardHeaders: pulumi.decodeOptionalInput(
        map['forwardHeaders'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      metadata: pulumi.decodeOptionalInput(
        map['metadata'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      observabilityMode: pulumi.decodeOptionalInput(
        map['observabilityMode'],
        pulumi.decodeBool,
      ),
      service: pulumi.decodeInput(map['service'], pulumi.decodeString),
      supportedEvents: pulumi.decodeOptionalInput(
        map['supportedEvents'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      timeout: pulumi.decodeOptionalInput(map['timeout'], pulumi.decodeString),
    );
  }
}
