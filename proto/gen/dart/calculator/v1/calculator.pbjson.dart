// This is a generated file - do not edit.
//
// Generated from calculator/v1/calculator.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports
// ignore_for_file: unused_import

import 'dart:convert' as $convert;
import 'dart:core' as $core;
import 'dart:typed_data' as $typed_data;

@$core.Deprecated('Use addRequestDescriptor instead')
const AddRequest$json = {
  '1': 'AddRequest',
  '2': [
    {'1': 'a', '3': 1, '4': 1, '5': 5, '10': 'a'},
    {'1': 'b', '3': 2, '4': 1, '5': 5, '10': 'b'},
  ],
};

/// Descriptor for `AddRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List addRequestDescriptor = $convert
    .base64Decode('CgpBZGRSZXF1ZXN0EgwKAWEYASABKAVSAWESDAoBYhgCIAEoBVIBYg==');

@$core.Deprecated('Use addResponseDescriptor instead')
const AddResponse$json = {
  '1': 'AddResponse',
  '2': [
    {'1': 'result', '3': 1, '4': 1, '5': 5, '10': 'result'},
  ],
};

/// Descriptor for `AddResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List addResponseDescriptor = $convert
    .base64Decode('CgtBZGRSZXNwb25zZRIWCgZyZXN1bHQYASABKAVSBnJlc3VsdA==');

const $core.Map<$core.String, $core.dynamic> CalculatorServiceBase$json = {
  '1': 'CalculatorService',
  '2': [
    {
      '1': 'Add',
      '2': '.calculator.v1.AddRequest',
      '3': '.calculator.v1.AddResponse',
      '4': {}
    },
  ],
};

@$core.Deprecated('Use calculatorServiceDescriptor instead')
const $core.Map<$core.String, $core.Map<$core.String, $core.dynamic>>
    CalculatorServiceBase$messageJson = {
  '.calculator.v1.AddRequest': AddRequest$json,
  '.calculator.v1.AddResponse': AddResponse$json,
};

/// Descriptor for `CalculatorService`. Decode as a `google.protobuf.ServiceDescriptorProto`.
final $typed_data.Uint8List calculatorServiceDescriptor = $convert.base64Decode(
    'ChFDYWxjdWxhdG9yU2VydmljZRJbCgNBZGQSGS5jYWxjdWxhdG9yLnYxLkFkZFJlcXVlc3QaGi'
    '5jYWxjdWxhdG9yLnYxLkFkZFJlc3BvbnNlIh2C0+STAhc6ASoiEi92MS9jYWxjdWxhdG9yL2Fk'
    'ZA==');
