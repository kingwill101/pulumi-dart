import 'package:pulumi/src/pulumirpc/pulumi/source.pb.dart' as pulumi_source;

/// {@template pulumi.source_position.metadata}
/// Captured source position and stack trace metadata for an RPC request.
/// {@endtemplate}
///
class RequestSourceMetadata {
  final pulumi_source.SourcePosition? sourcePosition;
  final pulumi_source.StackTrace stackTrace;

  const RequestSourceMetadata({
    required this.sourcePosition,
    required this.stackTrace,
  });
}

/// Captures source metadata from a Dart [StackTrace].
///
/// Internal Pulumi SDK frames are filtered to prefer user-code frames.
/// [skipFrames] omits additional caller frames (for example the concrete
/// resource constructor frame) so the reported source position points at the
/// caller of the generated or user-defined resource class.
RequestSourceMetadata captureRequestSourceMetadata(
  StackTrace stackTrace, {
  int maxFrames = 32,
  int skipFrames = 0,
}) {
  final candidates = <pulumi_source.StackFrame>[];
  for (final line in stackTrace.toString().split('\n')) {
    final frame = _parseStackFrame(line.trim());
    if (frame == null) {
      continue;
    }
    final uri = frame.pc.uri;
    if (_isPulumiInternalFrame(uri) || uri.startsWith('dart:')) {
      continue;
    }
    candidates.add(frame);
    if (candidates.length >= maxFrames + skipFrames) {
      break;
    }
  }

  var selected = candidates;
  if (skipFrames > 0 && selected.length > skipFrames) {
    selected = selected.sublist(skipFrames);
  }
  if (selected.length > maxFrames) {
    selected = selected.sublist(0, maxFrames);
  }

  final fileFrames = selected
      .where((frame) => frame.pc.uri.startsWith('file:'))
      .toList(growable: false);
  final frames = fileFrames.isNotEmpty ? fileFrames : selected;
  final sourcePosition = frames.isNotEmpty ? frames.first.pc : null;

  return RequestSourceMetadata(
    sourcePosition: sourcePosition,
    stackTrace: pulumi_source.StackTrace(frames: frames),
  );
}

/// Applies request source metadata to a protobuf request payload.
void applyRequestSourceMetadata(
  dynamic request,
  StackTrace stackTrace, {
  String parentStackTraceHandle = '',
  RequestSourceMetadata? metadata,
}) {
  metadata ??= captureRequestSourceMetadata(stackTrace);
  if (metadata.sourcePosition != null) {
    request.sourcePosition = metadata.sourcePosition!;
  }
  request.stackTrace = metadata.stackTrace;
  if (parentStackTraceHandle.isNotEmpty) {
    request.parentStackTraceHandle = parentStackTraceHandle;
  }
}

pulumi_source.StackFrame? _parseStackFrame(String line) {
  if (line.isEmpty || line == '<asynchronous suspension>') {
    return null;
  }

  final withColumn = RegExp(
    r'^#\d+\s+.+ \((.+):(\d+):(\d+)\)$',
  ).firstMatch(line);
  final withoutColumn = withColumn == null
      ? RegExp(r'^#\d+\s+.+ \((.+):(\d+)\)$').firstMatch(line)
      : null;
  final match = withColumn ?? withoutColumn;
  if (match == null) {
    return null;
  }

  final uri = match.group(1);
  final lineNumber = int.tryParse(match.group(2) ?? '');
  final columnNumber = withColumn != null
      ? int.tryParse(match.group(3) ?? '')
      : 0;
  if (uri == null || lineNumber == null || columnNumber == null) {
    return null;
  }

  return pulumi_source.StackFrame(
    pc: pulumi_source.SourcePosition(
      uri: uri,
      line: lineNumber,
      column: columnNumber,
    ),
  );
}

bool _isPulumiInternalFrame(String uri) {
  final normalized = uri.replaceAll('\\', '/');
  return normalized.contains('/pulumi-dart/lib/src/') ||
      normalized.contains('package:pulumi/src/');
}
