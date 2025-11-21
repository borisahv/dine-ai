// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'v1_organizations_organization_id_projects_project_id_forms_form_id_responses_response_id_get200_response_fields_inner.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesResponseIdGet200ResponseFieldsInner
    extends V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesResponseIdGet200ResponseFieldsInner {
  @override
  final String? id;
  @override
  final String? name;
  @override
  final String? type;
  @override
  final BuiltList<int>? intValues;
  @override
  final BuiltList<String>? textValues;

  factory _$V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesResponseIdGet200ResponseFieldsInner(
          [void Function(
                  V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesResponseIdGet200ResponseFieldsInnerBuilder)?
              updates]) =>
      (new V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesResponseIdGet200ResponseFieldsInnerBuilder()
            ..update(updates))
          ._build();

  _$V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesResponseIdGet200ResponseFieldsInner._(
      {this.id, this.name, this.type, this.intValues, this.textValues})
      : super._();

  @override
  V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesResponseIdGet200ResponseFieldsInner
      rebuild(
              void Function(
                      V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesResponseIdGet200ResponseFieldsInnerBuilder)
                  updates) =>
          (toBuilder()..update(updates)).build();

  @override
  V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesResponseIdGet200ResponseFieldsInnerBuilder
      toBuilder() =>
          new V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesResponseIdGet200ResponseFieldsInnerBuilder()
            ..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other
            is V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesResponseIdGet200ResponseFieldsInner &&
        id == other.id &&
        name == other.name &&
        type == other.type &&
        intValues == other.intValues &&
        textValues == other.textValues;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jc(_$hash, type.hashCode);
    _$hash = $jc(_$hash, intValues.hashCode);
    _$hash = $jc(_$hash, textValues.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(
            r'V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesResponseIdGet200ResponseFieldsInner')
          ..add('id', id)
          ..add('name', name)
          ..add('type', type)
          ..add('intValues', intValues)
          ..add('textValues', textValues))
        .toString();
  }
}

class V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesResponseIdGet200ResponseFieldsInnerBuilder
    implements
        Builder<
            V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesResponseIdGet200ResponseFieldsInner,
            V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesResponseIdGet200ResponseFieldsInnerBuilder> {
  _$V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesResponseIdGet200ResponseFieldsInner?
      _$v;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  String? _type;
  String? get type => _$this._type;
  set type(String? type) => _$this._type = type;

  ListBuilder<int>? _intValues;
  ListBuilder<int> get intValues =>
      _$this._intValues ??= new ListBuilder<int>();
  set intValues(ListBuilder<int>? intValues) => _$this._intValues = intValues;

  ListBuilder<String>? _textValues;
  ListBuilder<String> get textValues =>
      _$this._textValues ??= new ListBuilder<String>();
  set textValues(ListBuilder<String>? textValues) =>
      _$this._textValues = textValues;

  V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesResponseIdGet200ResponseFieldsInnerBuilder() {
    V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesResponseIdGet200ResponseFieldsInner
        ._defaults(this);
  }

  V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesResponseIdGet200ResponseFieldsInnerBuilder
      get _$this {
    final $v = _$v;
    if ($v != null) {
      _id = $v.id;
      _name = $v.name;
      _type = $v.type;
      _intValues = $v.intValues?.toBuilder();
      _textValues = $v.textValues?.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(
      V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesResponseIdGet200ResponseFieldsInner
          other) {
    ArgumentError.checkNotNull(other, 'other');
    _$v = other
        as _$V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesResponseIdGet200ResponseFieldsInner;
  }

  @override
  void update(
      void Function(
              V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesResponseIdGet200ResponseFieldsInnerBuilder)?
          updates) {
    if (updates != null) updates(this);
  }

  @override
  V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesResponseIdGet200ResponseFieldsInner
      build() => _build();

  _$V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesResponseIdGet200ResponseFieldsInner
      _build() {
    _$V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesResponseIdGet200ResponseFieldsInner
        _$result;
    try {
      _$result = _$v ??
          new _$V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesResponseIdGet200ResponseFieldsInner
              ._(
            id: id,
            name: name,
            type: type,
            intValues: _intValues?.build(),
            textValues: _textValues?.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'intValues';
        _intValues?.build();
        _$failedField = 'textValues';
        _textValues?.build();
      } catch (e) {
        throw new BuiltValueNestedFieldError(
            r'V1OrganizationsOrganizationIdProjectsProjectIdFormsFormIdResponsesResponseIdGet200ResponseFieldsInner',
            _$failedField,
            e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
