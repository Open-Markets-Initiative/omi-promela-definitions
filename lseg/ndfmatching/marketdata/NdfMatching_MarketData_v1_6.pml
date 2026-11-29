/*
 * London Stock Exchange Market Data
 *
 * Generated from the binary model. Every record is a run of fields, and spin checks the two
 * claims the model's rules call for: that encoding a record writes the bytes its fields say,
 * and that decoding those bytes gives the record back and consumes exactly what was written.
 *
 * A field is the bytes it occupies. Nothing is read as an integer: spin evaluates an int in
 * 32 bits, as TLC does, so a field wider than that has no range a checker could enumerate,
 * and bytes are exact at any width. No rule stated here depends on a value.
 *
 * Each record is checked at four patterns: every byte zero, every byte the space a text
 * field pads with, every byte with all bits set, and the ramp - each byte holding where it
 * lies, which is what catches a field written or read out of place.
 *
 * What this definition does not state, and the model does:
 *   - a run filling what frames it
 *   - a field present only on a condition
 *   - a block whose stated length holds more than its fields
 *   - a run counted by a field
 *
 * License: MIT No Attribution
 */

/* ---- The wire ---------------------------------------------------------------- */

/* the widest record this protocol states, which is the most a check writes at once */
#define WIRE 71

/* the bytes a record is written to and read back from */
byte wire[WIRE];

/* where the next byte is written or read, so a nested record carries on from its holder */
int at;

/* ---- Sof Header: 6 bytes ----------------------------------------------------- */

/* Simple Open Framing Header */
typedef SofHeader {
  byte message_length[4];
  byte encoding_type[2]
};

int sof_header_at;

/* every byte of Sof Header set to one value */
inline fill_sof_header(sof_header_record, sof_header_value) {
  sof_header_at = 0;
  do
  :: sof_header_at < 4 -> sof_header_record.message_length[sof_header_at] = sof_header_value; sof_header_at = sof_header_at + 1
  :: else -> break
  od;
  sof_header_at = 0;
  do
  :: sof_header_at < 2 -> sof_header_record.encoding_type[sof_header_at] = sof_header_value; sof_header_at = sof_header_at + 1
  :: else -> break
  od;
  skip
}

/* each byte of Sof Header set to where it lies, so a field read out of place says so */
inline ramp_sof_header(sof_header_record, sof_header_base) {
  sof_header_at = 0;
  do
  :: sof_header_at < 4 -> sof_header_record.message_length[sof_header_at] = (sof_header_base + 0 + sof_header_at + 1) % 256; sof_header_at = sof_header_at + 1
  :: else -> break
  od;
  sof_header_at = 0;
  do
  :: sof_header_at < 2 -> sof_header_record.encoding_type[sof_header_at] = (sof_header_base + 4 + sof_header_at + 1) % 256; sof_header_at = sof_header_at + 1
  :: else -> break
  od;
  skip
}

/* Sof Header to the wire, 6 bytes from where the cursor stands */
inline encode_sof_header(sof_header_record) {
  sof_header_at = 0;
  do
  :: sof_header_at < 4 -> wire[at] = sof_header_record.message_length[sof_header_at]; at = at + 1; sof_header_at = sof_header_at + 1
  :: else -> break
  od;
  sof_header_at = 0;
  do
  :: sof_header_at < 2 -> wire[at] = sof_header_record.encoding_type[sof_header_at]; at = at + 1; sof_header_at = sof_header_at + 1
  :: else -> break
  od;
  skip
}

/* Sof Header off the wire, 6 bytes from where the cursor stands */
inline decode_sof_header(sof_header_record) {
  sof_header_at = 0;
  do
  :: sof_header_at < 4 -> sof_header_record.message_length[sof_header_at] = wire[at]; at = at + 1; sof_header_at = sof_header_at + 1
  :: else -> break
  od;
  sof_header_at = 0;
  do
  :: sof_header_at < 2 -> sof_header_record.encoding_type[sof_header_at] = wire[at]; at = at + 1; sof_header_at = sof_header_at + 1
  :: else -> break
  od;
  skip
}

/* what was read of Sof Header is what was written, byte for byte */
inline equal_sof_header(sof_header_read, sof_header_written) {
  sof_header_at = 0;
  do
  :: sof_header_at < 4 -> assert(sof_header_read.message_length[sof_header_at] == sof_header_written.message_length[sof_header_at]); sof_header_at = sof_header_at + 1
  :: else -> break
  od;
  sof_header_at = 0;
  do
  :: sof_header_at < 2 -> assert(sof_header_read.encoding_type[sof_header_at] == sof_header_written.encoding_type[sof_header_at]); sof_header_at = sof_header_at + 1
  :: else -> break
  od;
  skip
}

/* ---- Sbe Header: 12 bytes ---------------------------------------------------- */

/* Simple Binary Encoding Header */
typedef SbeHeader {
  byte block_length[2];
  byte template_id[2];
  byte schema_id[2];
  byte version[2];
  byte num_groups[2];
  byte num_var_data_fields[2]
};

int sbe_header_at;

/* every byte of Sbe Header set to one value */
inline fill_sbe_header(sbe_header_record, sbe_header_value) {
  sbe_header_at = 0;
  do
  :: sbe_header_at < 2 -> sbe_header_record.block_length[sbe_header_at] = sbe_header_value; sbe_header_at = sbe_header_at + 1
  :: else -> break
  od;
  sbe_header_at = 0;
  do
  :: sbe_header_at < 2 -> sbe_header_record.template_id[sbe_header_at] = sbe_header_value; sbe_header_at = sbe_header_at + 1
  :: else -> break
  od;
  sbe_header_at = 0;
  do
  :: sbe_header_at < 2 -> sbe_header_record.schema_id[sbe_header_at] = sbe_header_value; sbe_header_at = sbe_header_at + 1
  :: else -> break
  od;
  sbe_header_at = 0;
  do
  :: sbe_header_at < 2 -> sbe_header_record.version[sbe_header_at] = sbe_header_value; sbe_header_at = sbe_header_at + 1
  :: else -> break
  od;
  sbe_header_at = 0;
  do
  :: sbe_header_at < 2 -> sbe_header_record.num_groups[sbe_header_at] = sbe_header_value; sbe_header_at = sbe_header_at + 1
  :: else -> break
  od;
  sbe_header_at = 0;
  do
  :: sbe_header_at < 2 -> sbe_header_record.num_var_data_fields[sbe_header_at] = sbe_header_value; sbe_header_at = sbe_header_at + 1
  :: else -> break
  od;
  skip
}

/* each byte of Sbe Header set to where it lies, so a field read out of place says so */
inline ramp_sbe_header(sbe_header_record, sbe_header_base) {
  sbe_header_at = 0;
  do
  :: sbe_header_at < 2 -> sbe_header_record.block_length[sbe_header_at] = (sbe_header_base + 0 + sbe_header_at + 1) % 256; sbe_header_at = sbe_header_at + 1
  :: else -> break
  od;
  sbe_header_at = 0;
  do
  :: sbe_header_at < 2 -> sbe_header_record.template_id[sbe_header_at] = (sbe_header_base + 2 + sbe_header_at + 1) % 256; sbe_header_at = sbe_header_at + 1
  :: else -> break
  od;
  sbe_header_at = 0;
  do
  :: sbe_header_at < 2 -> sbe_header_record.schema_id[sbe_header_at] = (sbe_header_base + 4 + sbe_header_at + 1) % 256; sbe_header_at = sbe_header_at + 1
  :: else -> break
  od;
  sbe_header_at = 0;
  do
  :: sbe_header_at < 2 -> sbe_header_record.version[sbe_header_at] = (sbe_header_base + 6 + sbe_header_at + 1) % 256; sbe_header_at = sbe_header_at + 1
  :: else -> break
  od;
  sbe_header_at = 0;
  do
  :: sbe_header_at < 2 -> sbe_header_record.num_groups[sbe_header_at] = (sbe_header_base + 8 + sbe_header_at + 1) % 256; sbe_header_at = sbe_header_at + 1
  :: else -> break
  od;
  sbe_header_at = 0;
  do
  :: sbe_header_at < 2 -> sbe_header_record.num_var_data_fields[sbe_header_at] = (sbe_header_base + 10 + sbe_header_at + 1) % 256; sbe_header_at = sbe_header_at + 1
  :: else -> break
  od;
  skip
}

/* Sbe Header to the wire, 12 bytes from where the cursor stands */
inline encode_sbe_header(sbe_header_record) {
  sbe_header_at = 0;
  do
  :: sbe_header_at < 2 -> wire[at] = sbe_header_record.block_length[sbe_header_at]; at = at + 1; sbe_header_at = sbe_header_at + 1
  :: else -> break
  od;
  sbe_header_at = 0;
  do
  :: sbe_header_at < 2 -> wire[at] = sbe_header_record.template_id[sbe_header_at]; at = at + 1; sbe_header_at = sbe_header_at + 1
  :: else -> break
  od;
  sbe_header_at = 0;
  do
  :: sbe_header_at < 2 -> wire[at] = sbe_header_record.schema_id[sbe_header_at]; at = at + 1; sbe_header_at = sbe_header_at + 1
  :: else -> break
  od;
  sbe_header_at = 0;
  do
  :: sbe_header_at < 2 -> wire[at] = sbe_header_record.version[sbe_header_at]; at = at + 1; sbe_header_at = sbe_header_at + 1
  :: else -> break
  od;
  sbe_header_at = 0;
  do
  :: sbe_header_at < 2 -> wire[at] = sbe_header_record.num_groups[sbe_header_at]; at = at + 1; sbe_header_at = sbe_header_at + 1
  :: else -> break
  od;
  sbe_header_at = 0;
  do
  :: sbe_header_at < 2 -> wire[at] = sbe_header_record.num_var_data_fields[sbe_header_at]; at = at + 1; sbe_header_at = sbe_header_at + 1
  :: else -> break
  od;
  skip
}

/* Sbe Header off the wire, 12 bytes from where the cursor stands */
inline decode_sbe_header(sbe_header_record) {
  sbe_header_at = 0;
  do
  :: sbe_header_at < 2 -> sbe_header_record.block_length[sbe_header_at] = wire[at]; at = at + 1; sbe_header_at = sbe_header_at + 1
  :: else -> break
  od;
  sbe_header_at = 0;
  do
  :: sbe_header_at < 2 -> sbe_header_record.template_id[sbe_header_at] = wire[at]; at = at + 1; sbe_header_at = sbe_header_at + 1
  :: else -> break
  od;
  sbe_header_at = 0;
  do
  :: sbe_header_at < 2 -> sbe_header_record.schema_id[sbe_header_at] = wire[at]; at = at + 1; sbe_header_at = sbe_header_at + 1
  :: else -> break
  od;
  sbe_header_at = 0;
  do
  :: sbe_header_at < 2 -> sbe_header_record.version[sbe_header_at] = wire[at]; at = at + 1; sbe_header_at = sbe_header_at + 1
  :: else -> break
  od;
  sbe_header_at = 0;
  do
  :: sbe_header_at < 2 -> sbe_header_record.num_groups[sbe_header_at] = wire[at]; at = at + 1; sbe_header_at = sbe_header_at + 1
  :: else -> break
  od;
  sbe_header_at = 0;
  do
  :: sbe_header_at < 2 -> sbe_header_record.num_var_data_fields[sbe_header_at] = wire[at]; at = at + 1; sbe_header_at = sbe_header_at + 1
  :: else -> break
  od;
  skip
}

/* what was read of Sbe Header is what was written, byte for byte */
inline equal_sbe_header(sbe_header_read, sbe_header_written) {
  sbe_header_at = 0;
  do
  :: sbe_header_at < 2 -> assert(sbe_header_read.block_length[sbe_header_at] == sbe_header_written.block_length[sbe_header_at]); sbe_header_at = sbe_header_at + 1
  :: else -> break
  od;
  sbe_header_at = 0;
  do
  :: sbe_header_at < 2 -> assert(sbe_header_read.template_id[sbe_header_at] == sbe_header_written.template_id[sbe_header_at]); sbe_header_at = sbe_header_at + 1
  :: else -> break
  od;
  sbe_header_at = 0;
  do
  :: sbe_header_at < 2 -> assert(sbe_header_read.schema_id[sbe_header_at] == sbe_header_written.schema_id[sbe_header_at]); sbe_header_at = sbe_header_at + 1
  :: else -> break
  od;
  sbe_header_at = 0;
  do
  :: sbe_header_at < 2 -> assert(sbe_header_read.version[sbe_header_at] == sbe_header_written.version[sbe_header_at]); sbe_header_at = sbe_header_at + 1
  :: else -> break
  od;
  sbe_header_at = 0;
  do
  :: sbe_header_at < 2 -> assert(sbe_header_read.num_groups[sbe_header_at] == sbe_header_written.num_groups[sbe_header_at]); sbe_header_at = sbe_header_at + 1
  :: else -> break
  od;
  sbe_header_at = 0;
  do
  :: sbe_header_at < 2 -> assert(sbe_header_read.num_var_data_fields[sbe_header_at] == sbe_header_written.num_var_data_fields[sbe_header_at]); sbe_header_at = sbe_header_at + 1
  :: else -> break
  od;
  skip
}

/* ---- Credentials: 41 bytes --------------------------------------------------- */

/* NegotiateMessage */
typedef Credentials {
  byte user_name[11];
  byte password[15];
  byte new_password[15]
};

int credentials_at;

/* every byte of Credentials set to one value */
inline fill_credentials(credentials_record, credentials_value) {
  credentials_at = 0;
  do
  :: credentials_at < 11 -> credentials_record.user_name[credentials_at] = credentials_value; credentials_at = credentials_at + 1
  :: else -> break
  od;
  credentials_at = 0;
  do
  :: credentials_at < 15 -> credentials_record.password[credentials_at] = credentials_value; credentials_at = credentials_at + 1
  :: else -> break
  od;
  credentials_at = 0;
  do
  :: credentials_at < 15 -> credentials_record.new_password[credentials_at] = credentials_value; credentials_at = credentials_at + 1
  :: else -> break
  od;
  skip
}

/* each byte of Credentials set to where it lies, so a field read out of place says so */
inline ramp_credentials(credentials_record, credentials_base) {
  credentials_at = 0;
  do
  :: credentials_at < 11 -> credentials_record.user_name[credentials_at] = (credentials_base + 0 + credentials_at + 1) % 256; credentials_at = credentials_at + 1
  :: else -> break
  od;
  credentials_at = 0;
  do
  :: credentials_at < 15 -> credentials_record.password[credentials_at] = (credentials_base + 11 + credentials_at + 1) % 256; credentials_at = credentials_at + 1
  :: else -> break
  od;
  credentials_at = 0;
  do
  :: credentials_at < 15 -> credentials_record.new_password[credentials_at] = (credentials_base + 26 + credentials_at + 1) % 256; credentials_at = credentials_at + 1
  :: else -> break
  od;
  skip
}

/* Credentials to the wire, 41 bytes from where the cursor stands */
inline encode_credentials(credentials_record) {
  credentials_at = 0;
  do
  :: credentials_at < 11 -> wire[at] = credentials_record.user_name[credentials_at]; at = at + 1; credentials_at = credentials_at + 1
  :: else -> break
  od;
  credentials_at = 0;
  do
  :: credentials_at < 15 -> wire[at] = credentials_record.password[credentials_at]; at = at + 1; credentials_at = credentials_at + 1
  :: else -> break
  od;
  credentials_at = 0;
  do
  :: credentials_at < 15 -> wire[at] = credentials_record.new_password[credentials_at]; at = at + 1; credentials_at = credentials_at + 1
  :: else -> break
  od;
  skip
}

/* Credentials off the wire, 41 bytes from where the cursor stands */
inline decode_credentials(credentials_record) {
  credentials_at = 0;
  do
  :: credentials_at < 11 -> credentials_record.user_name[credentials_at] = wire[at]; at = at + 1; credentials_at = credentials_at + 1
  :: else -> break
  od;
  credentials_at = 0;
  do
  :: credentials_at < 15 -> credentials_record.password[credentials_at] = wire[at]; at = at + 1; credentials_at = credentials_at + 1
  :: else -> break
  od;
  credentials_at = 0;
  do
  :: credentials_at < 15 -> credentials_record.new_password[credentials_at] = wire[at]; at = at + 1; credentials_at = credentials_at + 1
  :: else -> break
  od;
  skip
}

/* what was read of Credentials is what was written, byte for byte */
inline equal_credentials(credentials_read, credentials_written) {
  credentials_at = 0;
  do
  :: credentials_at < 11 -> assert(credentials_read.user_name[credentials_at] == credentials_written.user_name[credentials_at]); credentials_at = credentials_at + 1
  :: else -> break
  od;
  credentials_at = 0;
  do
  :: credentials_at < 15 -> assert(credentials_read.password[credentials_at] == credentials_written.password[credentials_at]); credentials_at = credentials_at + 1
  :: else -> break
  od;
  credentials_at = 0;
  do
  :: credentials_at < 15 -> assert(credentials_read.new_password[credentials_at] == credentials_written.new_password[credentials_at]); credentials_at = credentials_at + 1
  :: else -> break
  od;
  skip
}

/* ---- Negotiate Message: 71 bytes --------------------------------------------- */

/* NegotiateMessage */
typedef NegotiateMessage {
  byte message_type;
  byte session_id[20];
  byte timestamp[8];
  byte flow;
  Credentials credentials
};

int negotiate_message_at;

/* every byte of Negotiate Message set to one value */
inline fill_negotiate_message(negotiate_message_record, negotiate_message_value) {
  negotiate_message_record.message_type = negotiate_message_value;
  negotiate_message_at = 0;
  do
  :: negotiate_message_at < 20 -> negotiate_message_record.session_id[negotiate_message_at] = negotiate_message_value; negotiate_message_at = negotiate_message_at + 1
  :: else -> break
  od;
  negotiate_message_at = 0;
  do
  :: negotiate_message_at < 8 -> negotiate_message_record.timestamp[negotiate_message_at] = negotiate_message_value; negotiate_message_at = negotiate_message_at + 1
  :: else -> break
  od;
  negotiate_message_record.flow = negotiate_message_value;
  fill_credentials(negotiate_message_record.credentials, negotiate_message_value);
  skip
}

/* each byte of Negotiate Message set to where it lies, so a field read out of place says so */
inline ramp_negotiate_message(negotiate_message_record, negotiate_message_base) {
  negotiate_message_record.message_type = (negotiate_message_base + 0 + 1) % 256;
  negotiate_message_at = 0;
  do
  :: negotiate_message_at < 20 -> negotiate_message_record.session_id[negotiate_message_at] = (negotiate_message_base + 1 + negotiate_message_at + 1) % 256; negotiate_message_at = negotiate_message_at + 1
  :: else -> break
  od;
  negotiate_message_at = 0;
  do
  :: negotiate_message_at < 8 -> negotiate_message_record.timestamp[negotiate_message_at] = (negotiate_message_base + 21 + negotiate_message_at + 1) % 256; negotiate_message_at = negotiate_message_at + 1
  :: else -> break
  od;
  negotiate_message_record.flow = (negotiate_message_base + 29 + 1) % 256;
  ramp_credentials(negotiate_message_record.credentials, negotiate_message_base + 30);
  skip
}

/* Negotiate Message to the wire, 71 bytes from where the cursor stands */
inline encode_negotiate_message(negotiate_message_record) {
  wire[at] = negotiate_message_record.message_type; at = at + 1;
  negotiate_message_at = 0;
  do
  :: negotiate_message_at < 20 -> wire[at] = negotiate_message_record.session_id[negotiate_message_at]; at = at + 1; negotiate_message_at = negotiate_message_at + 1
  :: else -> break
  od;
  negotiate_message_at = 0;
  do
  :: negotiate_message_at < 8 -> wire[at] = negotiate_message_record.timestamp[negotiate_message_at]; at = at + 1; negotiate_message_at = negotiate_message_at + 1
  :: else -> break
  od;
  wire[at] = negotiate_message_record.flow; at = at + 1;
  encode_credentials(negotiate_message_record.credentials);
  skip
}

/* Negotiate Message off the wire, 71 bytes from where the cursor stands */
inline decode_negotiate_message(negotiate_message_record) {
  negotiate_message_record.message_type = wire[at]; at = at + 1;
  negotiate_message_at = 0;
  do
  :: negotiate_message_at < 20 -> negotiate_message_record.session_id[negotiate_message_at] = wire[at]; at = at + 1; negotiate_message_at = negotiate_message_at + 1
  :: else -> break
  od;
  negotiate_message_at = 0;
  do
  :: negotiate_message_at < 8 -> negotiate_message_record.timestamp[negotiate_message_at] = wire[at]; at = at + 1; negotiate_message_at = negotiate_message_at + 1
  :: else -> break
  od;
  negotiate_message_record.flow = wire[at]; at = at + 1;
  decode_credentials(negotiate_message_record.credentials);
  skip
}

/* what was read of Negotiate Message is what was written, byte for byte */
inline equal_negotiate_message(negotiate_message_read, negotiate_message_written) {
  assert(negotiate_message_read.message_type == negotiate_message_written.message_type);
  negotiate_message_at = 0;
  do
  :: negotiate_message_at < 20 -> assert(negotiate_message_read.session_id[negotiate_message_at] == negotiate_message_written.session_id[negotiate_message_at]); negotiate_message_at = negotiate_message_at + 1
  :: else -> break
  od;
  negotiate_message_at = 0;
  do
  :: negotiate_message_at < 8 -> assert(negotiate_message_read.timestamp[negotiate_message_at] == negotiate_message_written.timestamp[negotiate_message_at]); negotiate_message_at = negotiate_message_at + 1
  :: else -> break
  od;
  assert(negotiate_message_read.flow == negotiate_message_written.flow);
  equal_credentials(negotiate_message_read.credentials, negotiate_message_written.credentials);
  skip
}

/* ---- Establish Message: 33 bytes --------------------------------------------- */

/* EstablishMessage */
typedef EstablishMessage {
  byte message_type;
  byte session_id[20];
  byte timestamp[8];
  byte keep_alive_interval[4]
};

int establish_message_at;

/* every byte of Establish Message set to one value */
inline fill_establish_message(establish_message_record, establish_message_value) {
  establish_message_record.message_type = establish_message_value;
  establish_message_at = 0;
  do
  :: establish_message_at < 20 -> establish_message_record.session_id[establish_message_at] = establish_message_value; establish_message_at = establish_message_at + 1
  :: else -> break
  od;
  establish_message_at = 0;
  do
  :: establish_message_at < 8 -> establish_message_record.timestamp[establish_message_at] = establish_message_value; establish_message_at = establish_message_at + 1
  :: else -> break
  od;
  establish_message_at = 0;
  do
  :: establish_message_at < 4 -> establish_message_record.keep_alive_interval[establish_message_at] = establish_message_value; establish_message_at = establish_message_at + 1
  :: else -> break
  od;
  skip
}

/* each byte of Establish Message set to where it lies, so a field read out of place says so */
inline ramp_establish_message(establish_message_record, establish_message_base) {
  establish_message_record.message_type = (establish_message_base + 0 + 1) % 256;
  establish_message_at = 0;
  do
  :: establish_message_at < 20 -> establish_message_record.session_id[establish_message_at] = (establish_message_base + 1 + establish_message_at + 1) % 256; establish_message_at = establish_message_at + 1
  :: else -> break
  od;
  establish_message_at = 0;
  do
  :: establish_message_at < 8 -> establish_message_record.timestamp[establish_message_at] = (establish_message_base + 21 + establish_message_at + 1) % 256; establish_message_at = establish_message_at + 1
  :: else -> break
  od;
  establish_message_at = 0;
  do
  :: establish_message_at < 4 -> establish_message_record.keep_alive_interval[establish_message_at] = (establish_message_base + 29 + establish_message_at + 1) % 256; establish_message_at = establish_message_at + 1
  :: else -> break
  od;
  skip
}

/* Establish Message to the wire, 33 bytes from where the cursor stands */
inline encode_establish_message(establish_message_record) {
  wire[at] = establish_message_record.message_type; at = at + 1;
  establish_message_at = 0;
  do
  :: establish_message_at < 20 -> wire[at] = establish_message_record.session_id[establish_message_at]; at = at + 1; establish_message_at = establish_message_at + 1
  :: else -> break
  od;
  establish_message_at = 0;
  do
  :: establish_message_at < 8 -> wire[at] = establish_message_record.timestamp[establish_message_at]; at = at + 1; establish_message_at = establish_message_at + 1
  :: else -> break
  od;
  establish_message_at = 0;
  do
  :: establish_message_at < 4 -> wire[at] = establish_message_record.keep_alive_interval[establish_message_at]; at = at + 1; establish_message_at = establish_message_at + 1
  :: else -> break
  od;
  skip
}

/* Establish Message off the wire, 33 bytes from where the cursor stands */
inline decode_establish_message(establish_message_record) {
  establish_message_record.message_type = wire[at]; at = at + 1;
  establish_message_at = 0;
  do
  :: establish_message_at < 20 -> establish_message_record.session_id[establish_message_at] = wire[at]; at = at + 1; establish_message_at = establish_message_at + 1
  :: else -> break
  od;
  establish_message_at = 0;
  do
  :: establish_message_at < 8 -> establish_message_record.timestamp[establish_message_at] = wire[at]; at = at + 1; establish_message_at = establish_message_at + 1
  :: else -> break
  od;
  establish_message_at = 0;
  do
  :: establish_message_at < 4 -> establish_message_record.keep_alive_interval[establish_message_at] = wire[at]; at = at + 1; establish_message_at = establish_message_at + 1
  :: else -> break
  od;
  skip
}

/* what was read of Establish Message is what was written, byte for byte */
inline equal_establish_message(establish_message_read, establish_message_written) {
  assert(establish_message_read.message_type == establish_message_written.message_type);
  establish_message_at = 0;
  do
  :: establish_message_at < 20 -> assert(establish_message_read.session_id[establish_message_at] == establish_message_written.session_id[establish_message_at]); establish_message_at = establish_message_at + 1
  :: else -> break
  od;
  establish_message_at = 0;
  do
  :: establish_message_at < 8 -> assert(establish_message_read.timestamp[establish_message_at] == establish_message_written.timestamp[establish_message_at]); establish_message_at = establish_message_at + 1
  :: else -> break
  od;
  establish_message_at = 0;
  do
  :: establish_message_at < 4 -> assert(establish_message_read.keep_alive_interval[establish_message_at] == establish_message_written.keep_alive_interval[establish_message_at]); establish_message_at = establish_message_at + 1
  :: else -> break
  od;
  skip
}

/* ---- Heartbeat Message: 1 bytes ---------------------------------------------- */

/* HeartbeatMessage */
typedef HeartbeatMessage {
  byte message_type
};

/* every byte of Heartbeat Message set to one value */
inline fill_heartbeat_message(heartbeat_message_record, heartbeat_message_value) {
  heartbeat_message_record.message_type = heartbeat_message_value;
  skip
}

/* each byte of Heartbeat Message set to where it lies, so a field read out of place says so */
inline ramp_heartbeat_message(heartbeat_message_record, heartbeat_message_base) {
  heartbeat_message_record.message_type = (heartbeat_message_base + 0 + 1) % 256;
  skip
}

/* Heartbeat Message to the wire, 1 bytes from where the cursor stands */
inline encode_heartbeat_message(heartbeat_message_record) {
  wire[at] = heartbeat_message_record.message_type; at = at + 1;
  skip
}

/* Heartbeat Message off the wire, 1 bytes from where the cursor stands */
inline decode_heartbeat_message(heartbeat_message_record) {
  heartbeat_message_record.message_type = wire[at]; at = at + 1;
  skip
}

/* what was read of Heartbeat Message is what was written, byte for byte */
inline equal_heartbeat_message(heartbeat_message_read, heartbeat_message_written) {
  assert(heartbeat_message_read.message_type == heartbeat_message_written.message_type);
  skip
}

/* ---- Classification: 2 bytes ------------------------------------------------- */

/* TopicMessage */
typedef Classification {
  byte md_partition_id;
  byte md_instance_id
};

/* every byte of Classification set to one value */
inline fill_classification(classification_record, classification_value) {
  classification_record.md_partition_id = classification_value;
  classification_record.md_instance_id = classification_value;
  skip
}

/* each byte of Classification set to where it lies, so a field read out of place says so */
inline ramp_classification(classification_record, classification_base) {
  classification_record.md_partition_id = (classification_base + 0 + 1) % 256;
  classification_record.md_instance_id = (classification_base + 1 + 1) % 256;
  skip
}

/* Classification to the wire, 2 bytes from where the cursor stands */
inline encode_classification(classification_record) {
  wire[at] = classification_record.md_partition_id; at = at + 1;
  wire[at] = classification_record.md_instance_id; at = at + 1;
  skip
}

/* Classification off the wire, 2 bytes from where the cursor stands */
inline decode_classification(classification_record) {
  classification_record.md_partition_id = wire[at]; at = at + 1;
  classification_record.md_instance_id = wire[at]; at = at + 1;
  skip
}

/* what was read of Classification is what was written, byte for byte */
inline equal_classification(classification_read, classification_written) {
  assert(classification_read.md_partition_id == classification_written.md_partition_id);
  assert(classification_read.md_instance_id == classification_written.md_instance_id);
  skip
}

/* ---- Topic Message: 24 bytes ------------------------------------------------- */

/* TopicMessage */
typedef TopicMessage {
  byte message_type;
  byte session_id[20];
  byte flow;
  Classification classification
};

int topic_message_at;

/* every byte of Topic Message set to one value */
inline fill_topic_message(topic_message_record, topic_message_value) {
  topic_message_record.message_type = topic_message_value;
  topic_message_at = 0;
  do
  :: topic_message_at < 20 -> topic_message_record.session_id[topic_message_at] = topic_message_value; topic_message_at = topic_message_at + 1
  :: else -> break
  od;
  topic_message_record.flow = topic_message_value;
  fill_classification(topic_message_record.classification, topic_message_value);
  skip
}

/* each byte of Topic Message set to where it lies, so a field read out of place says so */
inline ramp_topic_message(topic_message_record, topic_message_base) {
  topic_message_record.message_type = (topic_message_base + 0 + 1) % 256;
  topic_message_at = 0;
  do
  :: topic_message_at < 20 -> topic_message_record.session_id[topic_message_at] = (topic_message_base + 1 + topic_message_at + 1) % 256; topic_message_at = topic_message_at + 1
  :: else -> break
  od;
  topic_message_record.flow = (topic_message_base + 21 + 1) % 256;
  ramp_classification(topic_message_record.classification, topic_message_base + 22);
  skip
}

/* Topic Message to the wire, 24 bytes from where the cursor stands */
inline encode_topic_message(topic_message_record) {
  wire[at] = topic_message_record.message_type; at = at + 1;
  topic_message_at = 0;
  do
  :: topic_message_at < 20 -> wire[at] = topic_message_record.session_id[topic_message_at]; at = at + 1; topic_message_at = topic_message_at + 1
  :: else -> break
  od;
  wire[at] = topic_message_record.flow; at = at + 1;
  encode_classification(topic_message_record.classification);
  skip
}

/* Topic Message off the wire, 24 bytes from where the cursor stands */
inline decode_topic_message(topic_message_record) {
  topic_message_record.message_type = wire[at]; at = at + 1;
  topic_message_at = 0;
  do
  :: topic_message_at < 20 -> topic_message_record.session_id[topic_message_at] = wire[at]; at = at + 1; topic_message_at = topic_message_at + 1
  :: else -> break
  od;
  topic_message_record.flow = wire[at]; at = at + 1;
  decode_classification(topic_message_record.classification);
  skip
}

/* what was read of Topic Message is what was written, byte for byte */
inline equal_topic_message(topic_message_read, topic_message_written) {
  assert(topic_message_read.message_type == topic_message_written.message_type);
  topic_message_at = 0;
  do
  :: topic_message_at < 20 -> assert(topic_message_read.session_id[topic_message_at] == topic_message_written.session_id[topic_message_at]); topic_message_at = topic_message_at + 1
  :: else -> break
  od;
  assert(topic_message_read.flow == topic_message_written.flow);
  equal_classification(topic_message_read.classification, topic_message_written.classification);
  skip
}

/* ---- Context Message: 29 bytes ----------------------------------------------- */

/* ContextMessage */
typedef ContextMessage {
  byte message_type;
  byte session_id[20];
  byte next_seq_no[8]
};

int context_message_at;

/* every byte of Context Message set to one value */
inline fill_context_message(context_message_record, context_message_value) {
  context_message_record.message_type = context_message_value;
  context_message_at = 0;
  do
  :: context_message_at < 20 -> context_message_record.session_id[context_message_at] = context_message_value; context_message_at = context_message_at + 1
  :: else -> break
  od;
  context_message_at = 0;
  do
  :: context_message_at < 8 -> context_message_record.next_seq_no[context_message_at] = context_message_value; context_message_at = context_message_at + 1
  :: else -> break
  od;
  skip
}

/* each byte of Context Message set to where it lies, so a field read out of place says so */
inline ramp_context_message(context_message_record, context_message_base) {
  context_message_record.message_type = (context_message_base + 0 + 1) % 256;
  context_message_at = 0;
  do
  :: context_message_at < 20 -> context_message_record.session_id[context_message_at] = (context_message_base + 1 + context_message_at + 1) % 256; context_message_at = context_message_at + 1
  :: else -> break
  od;
  context_message_at = 0;
  do
  :: context_message_at < 8 -> context_message_record.next_seq_no[context_message_at] = (context_message_base + 21 + context_message_at + 1) % 256; context_message_at = context_message_at + 1
  :: else -> break
  od;
  skip
}

/* Context Message to the wire, 29 bytes from where the cursor stands */
inline encode_context_message(context_message_record) {
  wire[at] = context_message_record.message_type; at = at + 1;
  context_message_at = 0;
  do
  :: context_message_at < 20 -> wire[at] = context_message_record.session_id[context_message_at]; at = at + 1; context_message_at = context_message_at + 1
  :: else -> break
  od;
  context_message_at = 0;
  do
  :: context_message_at < 8 -> wire[at] = context_message_record.next_seq_no[context_message_at]; at = at + 1; context_message_at = context_message_at + 1
  :: else -> break
  od;
  skip
}

/* Context Message off the wire, 29 bytes from where the cursor stands */
inline decode_context_message(context_message_record) {
  context_message_record.message_type = wire[at]; at = at + 1;
  context_message_at = 0;
  do
  :: context_message_at < 20 -> context_message_record.session_id[context_message_at] = wire[at]; at = at + 1; context_message_at = context_message_at + 1
  :: else -> break
  od;
  context_message_at = 0;
  do
  :: context_message_at < 8 -> context_message_record.next_seq_no[context_message_at] = wire[at]; at = at + 1; context_message_at = context_message_at + 1
  :: else -> break
  od;
  skip
}

/* what was read of Context Message is what was written, byte for byte */
inline equal_context_message(context_message_read, context_message_written) {
  assert(context_message_read.message_type == context_message_written.message_type);
  context_message_at = 0;
  do
  :: context_message_at < 20 -> assert(context_message_read.session_id[context_message_at] == context_message_written.session_id[context_message_at]); context_message_at = context_message_at + 1
  :: else -> break
  od;
  context_message_at = 0;
  do
  :: context_message_at < 8 -> assert(context_message_read.next_seq_no[context_message_at] == context_message_written.next_seq_no[context_message_at]); context_message_at = context_message_at + 1
  :: else -> break
  od;
  skip
}

/* ---- Finished Sending Message: 29 bytes -------------------------------------- */

/* FinishedSendingMessage */
typedef FinishedSendingMessage {
  byte message_type;
  byte session_id[20];
  byte last_seq_no[8]
};

int finished_sending_message_at;

/* every byte of Finished Sending Message set to one value */
inline fill_finished_sending_message(finished_sending_message_record, finished_sending_message_value) {
  finished_sending_message_record.message_type = finished_sending_message_value;
  finished_sending_message_at = 0;
  do
  :: finished_sending_message_at < 20 -> finished_sending_message_record.session_id[finished_sending_message_at] = finished_sending_message_value; finished_sending_message_at = finished_sending_message_at + 1
  :: else -> break
  od;
  finished_sending_message_at = 0;
  do
  :: finished_sending_message_at < 8 -> finished_sending_message_record.last_seq_no[finished_sending_message_at] = finished_sending_message_value; finished_sending_message_at = finished_sending_message_at + 1
  :: else -> break
  od;
  skip
}

/* each byte of Finished Sending Message set to where it lies, so a field read out of place says so */
inline ramp_finished_sending_message(finished_sending_message_record, finished_sending_message_base) {
  finished_sending_message_record.message_type = (finished_sending_message_base + 0 + 1) % 256;
  finished_sending_message_at = 0;
  do
  :: finished_sending_message_at < 20 -> finished_sending_message_record.session_id[finished_sending_message_at] = (finished_sending_message_base + 1 + finished_sending_message_at + 1) % 256; finished_sending_message_at = finished_sending_message_at + 1
  :: else -> break
  od;
  finished_sending_message_at = 0;
  do
  :: finished_sending_message_at < 8 -> finished_sending_message_record.last_seq_no[finished_sending_message_at] = (finished_sending_message_base + 21 + finished_sending_message_at + 1) % 256; finished_sending_message_at = finished_sending_message_at + 1
  :: else -> break
  od;
  skip
}

/* Finished Sending Message to the wire, 29 bytes from where the cursor stands */
inline encode_finished_sending_message(finished_sending_message_record) {
  wire[at] = finished_sending_message_record.message_type; at = at + 1;
  finished_sending_message_at = 0;
  do
  :: finished_sending_message_at < 20 -> wire[at] = finished_sending_message_record.session_id[finished_sending_message_at]; at = at + 1; finished_sending_message_at = finished_sending_message_at + 1
  :: else -> break
  od;
  finished_sending_message_at = 0;
  do
  :: finished_sending_message_at < 8 -> wire[at] = finished_sending_message_record.last_seq_no[finished_sending_message_at]; at = at + 1; finished_sending_message_at = finished_sending_message_at + 1
  :: else -> break
  od;
  skip
}

/* Finished Sending Message off the wire, 29 bytes from where the cursor stands */
inline decode_finished_sending_message(finished_sending_message_record) {
  finished_sending_message_record.message_type = wire[at]; at = at + 1;
  finished_sending_message_at = 0;
  do
  :: finished_sending_message_at < 20 -> finished_sending_message_record.session_id[finished_sending_message_at] = wire[at]; at = at + 1; finished_sending_message_at = finished_sending_message_at + 1
  :: else -> break
  od;
  finished_sending_message_at = 0;
  do
  :: finished_sending_message_at < 8 -> finished_sending_message_record.last_seq_no[finished_sending_message_at] = wire[at]; at = at + 1; finished_sending_message_at = finished_sending_message_at + 1
  :: else -> break
  od;
  skip
}

/* what was read of Finished Sending Message is what was written, byte for byte */
inline equal_finished_sending_message(finished_sending_message_read, finished_sending_message_written) {
  assert(finished_sending_message_read.message_type == finished_sending_message_written.message_type);
  finished_sending_message_at = 0;
  do
  :: finished_sending_message_at < 20 -> assert(finished_sending_message_read.session_id[finished_sending_message_at] == finished_sending_message_written.session_id[finished_sending_message_at]); finished_sending_message_at = finished_sending_message_at + 1
  :: else -> break
  od;
  finished_sending_message_at = 0;
  do
  :: finished_sending_message_at < 8 -> assert(finished_sending_message_read.last_seq_no[finished_sending_message_at] == finished_sending_message_written.last_seq_no[finished_sending_message_at]); finished_sending_message_at = finished_sending_message_at + 1
  :: else -> break
  od;
  skip
}

/* ---- Security Definition Request Message: 10 bytes --------------------------- */

/* SecurityDefinitionRequestMessage */
typedef SecurityDefinitionRequestMessage {
  byte security_req_id[8];
  byte subscription_request_type_subscription_request_type_enum_sec_def;
  byte security_request_type
};

int security_definition_request_message_at;

/* every byte of Security Definition Request Message set to one value */
inline fill_security_definition_request_message(security_definition_request_message_record, security_definition_request_message_value) {
  security_definition_request_message_at = 0;
  do
  :: security_definition_request_message_at < 8 -> security_definition_request_message_record.security_req_id[security_definition_request_message_at] = security_definition_request_message_value; security_definition_request_message_at = security_definition_request_message_at + 1
  :: else -> break
  od;
  security_definition_request_message_record.subscription_request_type_subscription_request_type_enum_sec_def = security_definition_request_message_value;
  security_definition_request_message_record.security_request_type = security_definition_request_message_value;
  skip
}

/* each byte of Security Definition Request Message set to where it lies, so a field read out of place says so */
inline ramp_security_definition_request_message(security_definition_request_message_record, security_definition_request_message_base) {
  security_definition_request_message_at = 0;
  do
  :: security_definition_request_message_at < 8 -> security_definition_request_message_record.security_req_id[security_definition_request_message_at] = (security_definition_request_message_base + 0 + security_definition_request_message_at + 1) % 256; security_definition_request_message_at = security_definition_request_message_at + 1
  :: else -> break
  od;
  security_definition_request_message_record.subscription_request_type_subscription_request_type_enum_sec_def = (security_definition_request_message_base + 8 + 1) % 256;
  security_definition_request_message_record.security_request_type = (security_definition_request_message_base + 9 + 1) % 256;
  skip
}

/* Security Definition Request Message to the wire, 10 bytes from where the cursor stands */
inline encode_security_definition_request_message(security_definition_request_message_record) {
  security_definition_request_message_at = 0;
  do
  :: security_definition_request_message_at < 8 -> wire[at] = security_definition_request_message_record.security_req_id[security_definition_request_message_at]; at = at + 1; security_definition_request_message_at = security_definition_request_message_at + 1
  :: else -> break
  od;
  wire[at] = security_definition_request_message_record.subscription_request_type_subscription_request_type_enum_sec_def; at = at + 1;
  wire[at] = security_definition_request_message_record.security_request_type; at = at + 1;
  skip
}

/* Security Definition Request Message off the wire, 10 bytes from where the cursor stands */
inline decode_security_definition_request_message(security_definition_request_message_record) {
  security_definition_request_message_at = 0;
  do
  :: security_definition_request_message_at < 8 -> security_definition_request_message_record.security_req_id[security_definition_request_message_at] = wire[at]; at = at + 1; security_definition_request_message_at = security_definition_request_message_at + 1
  :: else -> break
  od;
  security_definition_request_message_record.subscription_request_type_subscription_request_type_enum_sec_def = wire[at]; at = at + 1;
  security_definition_request_message_record.security_request_type = wire[at]; at = at + 1;
  skip
}

/* what was read of Security Definition Request Message is what was written, byte for byte */
inline equal_security_definition_request_message(security_definition_request_message_read, security_definition_request_message_written) {
  security_definition_request_message_at = 0;
  do
  :: security_definition_request_message_at < 8 -> assert(security_definition_request_message_read.security_req_id[security_definition_request_message_at] == security_definition_request_message_written.security_req_id[security_definition_request_message_at]); security_definition_request_message_at = security_definition_request_message_at + 1
  :: else -> break
  od;
  assert(security_definition_request_message_read.subscription_request_type_subscription_request_type_enum_sec_def == security_definition_request_message_written.subscription_request_type_subscription_request_type_enum_sec_def);
  assert(security_definition_request_message_read.security_request_type == security_definition_request_message_written.security_request_type);
  skip
}

/* ---- Group Size Encoding: 8 bytes -------------------------------------------- */

/* groupSizeEncoding */
typedef GroupSizeEncoding {
  byte block_length[2];
  byte num_in_group[2];
  byte num_groups[2];
  byte num_var_data_fields[2]
};

int group_size_encoding_at;

/* every byte of Group Size Encoding set to one value */
inline fill_group_size_encoding(group_size_encoding_record, group_size_encoding_value) {
  group_size_encoding_at = 0;
  do
  :: group_size_encoding_at < 2 -> group_size_encoding_record.block_length[group_size_encoding_at] = group_size_encoding_value; group_size_encoding_at = group_size_encoding_at + 1
  :: else -> break
  od;
  group_size_encoding_at = 0;
  do
  :: group_size_encoding_at < 2 -> group_size_encoding_record.num_in_group[group_size_encoding_at] = group_size_encoding_value; group_size_encoding_at = group_size_encoding_at + 1
  :: else -> break
  od;
  group_size_encoding_at = 0;
  do
  :: group_size_encoding_at < 2 -> group_size_encoding_record.num_groups[group_size_encoding_at] = group_size_encoding_value; group_size_encoding_at = group_size_encoding_at + 1
  :: else -> break
  od;
  group_size_encoding_at = 0;
  do
  :: group_size_encoding_at < 2 -> group_size_encoding_record.num_var_data_fields[group_size_encoding_at] = group_size_encoding_value; group_size_encoding_at = group_size_encoding_at + 1
  :: else -> break
  od;
  skip
}

/* each byte of Group Size Encoding set to where it lies, so a field read out of place says so */
inline ramp_group_size_encoding(group_size_encoding_record, group_size_encoding_base) {
  group_size_encoding_at = 0;
  do
  :: group_size_encoding_at < 2 -> group_size_encoding_record.block_length[group_size_encoding_at] = (group_size_encoding_base + 0 + group_size_encoding_at + 1) % 256; group_size_encoding_at = group_size_encoding_at + 1
  :: else -> break
  od;
  group_size_encoding_at = 0;
  do
  :: group_size_encoding_at < 2 -> group_size_encoding_record.num_in_group[group_size_encoding_at] = (group_size_encoding_base + 2 + group_size_encoding_at + 1) % 256; group_size_encoding_at = group_size_encoding_at + 1
  :: else -> break
  od;
  group_size_encoding_at = 0;
  do
  :: group_size_encoding_at < 2 -> group_size_encoding_record.num_groups[group_size_encoding_at] = (group_size_encoding_base + 4 + group_size_encoding_at + 1) % 256; group_size_encoding_at = group_size_encoding_at + 1
  :: else -> break
  od;
  group_size_encoding_at = 0;
  do
  :: group_size_encoding_at < 2 -> group_size_encoding_record.num_var_data_fields[group_size_encoding_at] = (group_size_encoding_base + 6 + group_size_encoding_at + 1) % 256; group_size_encoding_at = group_size_encoding_at + 1
  :: else -> break
  od;
  skip
}

/* Group Size Encoding to the wire, 8 bytes from where the cursor stands */
inline encode_group_size_encoding(group_size_encoding_record) {
  group_size_encoding_at = 0;
  do
  :: group_size_encoding_at < 2 -> wire[at] = group_size_encoding_record.block_length[group_size_encoding_at]; at = at + 1; group_size_encoding_at = group_size_encoding_at + 1
  :: else -> break
  od;
  group_size_encoding_at = 0;
  do
  :: group_size_encoding_at < 2 -> wire[at] = group_size_encoding_record.num_in_group[group_size_encoding_at]; at = at + 1; group_size_encoding_at = group_size_encoding_at + 1
  :: else -> break
  od;
  group_size_encoding_at = 0;
  do
  :: group_size_encoding_at < 2 -> wire[at] = group_size_encoding_record.num_groups[group_size_encoding_at]; at = at + 1; group_size_encoding_at = group_size_encoding_at + 1
  :: else -> break
  od;
  group_size_encoding_at = 0;
  do
  :: group_size_encoding_at < 2 -> wire[at] = group_size_encoding_record.num_var_data_fields[group_size_encoding_at]; at = at + 1; group_size_encoding_at = group_size_encoding_at + 1
  :: else -> break
  od;
  skip
}

/* Group Size Encoding off the wire, 8 bytes from where the cursor stands */
inline decode_group_size_encoding(group_size_encoding_record) {
  group_size_encoding_at = 0;
  do
  :: group_size_encoding_at < 2 -> group_size_encoding_record.block_length[group_size_encoding_at] = wire[at]; at = at + 1; group_size_encoding_at = group_size_encoding_at + 1
  :: else -> break
  od;
  group_size_encoding_at = 0;
  do
  :: group_size_encoding_at < 2 -> group_size_encoding_record.num_in_group[group_size_encoding_at] = wire[at]; at = at + 1; group_size_encoding_at = group_size_encoding_at + 1
  :: else -> break
  od;
  group_size_encoding_at = 0;
  do
  :: group_size_encoding_at < 2 -> group_size_encoding_record.num_groups[group_size_encoding_at] = wire[at]; at = at + 1; group_size_encoding_at = group_size_encoding_at + 1
  :: else -> break
  od;
  group_size_encoding_at = 0;
  do
  :: group_size_encoding_at < 2 -> group_size_encoding_record.num_var_data_fields[group_size_encoding_at] = wire[at]; at = at + 1; group_size_encoding_at = group_size_encoding_at + 1
  :: else -> break
  od;
  skip
}

/* what was read of Group Size Encoding is what was written, byte for byte */
inline equal_group_size_encoding(group_size_encoding_read, group_size_encoding_written) {
  group_size_encoding_at = 0;
  do
  :: group_size_encoding_at < 2 -> assert(group_size_encoding_read.block_length[group_size_encoding_at] == group_size_encoding_written.block_length[group_size_encoding_at]); group_size_encoding_at = group_size_encoding_at + 1
  :: else -> break
  od;
  group_size_encoding_at = 0;
  do
  :: group_size_encoding_at < 2 -> assert(group_size_encoding_read.num_in_group[group_size_encoding_at] == group_size_encoding_written.num_in_group[group_size_encoding_at]); group_size_encoding_at = group_size_encoding_at + 1
  :: else -> break
  od;
  group_size_encoding_at = 0;
  do
  :: group_size_encoding_at < 2 -> assert(group_size_encoding_read.num_groups[group_size_encoding_at] == group_size_encoding_written.num_groups[group_size_encoding_at]); group_size_encoding_at = group_size_encoding_at + 1
  :: else -> break
  od;
  group_size_encoding_at = 0;
  do
  :: group_size_encoding_at < 2 -> assert(group_size_encoding_read.num_var_data_fields[group_size_encoding_at] == group_size_encoding_written.num_var_data_fields[group_size_encoding_at]); group_size_encoding_at = group_size_encoding_at + 1
  :: else -> break
  od;
  skip
}

/* ---- Security Status Message: 37 bytes --------------------------------------- */

/* SecurityStatusMessage */
typedef SecurityStatusMessage {
  byte transact_time[8];
  byte appl_id[8];
  byte appl_seq_no[8];
  byte security_id[10];
  byte md_security_trading_status;
  byte md_sub_book_type;
  byte md_halt_reason
};

int security_status_message_at;

/* every byte of Security Status Message set to one value */
inline fill_security_status_message(security_status_message_record, security_status_message_value) {
  security_status_message_at = 0;
  do
  :: security_status_message_at < 8 -> security_status_message_record.transact_time[security_status_message_at] = security_status_message_value; security_status_message_at = security_status_message_at + 1
  :: else -> break
  od;
  security_status_message_at = 0;
  do
  :: security_status_message_at < 8 -> security_status_message_record.appl_id[security_status_message_at] = security_status_message_value; security_status_message_at = security_status_message_at + 1
  :: else -> break
  od;
  security_status_message_at = 0;
  do
  :: security_status_message_at < 8 -> security_status_message_record.appl_seq_no[security_status_message_at] = security_status_message_value; security_status_message_at = security_status_message_at + 1
  :: else -> break
  od;
  security_status_message_at = 0;
  do
  :: security_status_message_at < 10 -> security_status_message_record.security_id[security_status_message_at] = security_status_message_value; security_status_message_at = security_status_message_at + 1
  :: else -> break
  od;
  security_status_message_record.md_security_trading_status = security_status_message_value;
  security_status_message_record.md_sub_book_type = security_status_message_value;
  security_status_message_record.md_halt_reason = security_status_message_value;
  skip
}

/* each byte of Security Status Message set to where it lies, so a field read out of place says so */
inline ramp_security_status_message(security_status_message_record, security_status_message_base) {
  security_status_message_at = 0;
  do
  :: security_status_message_at < 8 -> security_status_message_record.transact_time[security_status_message_at] = (security_status_message_base + 0 + security_status_message_at + 1) % 256; security_status_message_at = security_status_message_at + 1
  :: else -> break
  od;
  security_status_message_at = 0;
  do
  :: security_status_message_at < 8 -> security_status_message_record.appl_id[security_status_message_at] = (security_status_message_base + 8 + security_status_message_at + 1) % 256; security_status_message_at = security_status_message_at + 1
  :: else -> break
  od;
  security_status_message_at = 0;
  do
  :: security_status_message_at < 8 -> security_status_message_record.appl_seq_no[security_status_message_at] = (security_status_message_base + 16 + security_status_message_at + 1) % 256; security_status_message_at = security_status_message_at + 1
  :: else -> break
  od;
  security_status_message_at = 0;
  do
  :: security_status_message_at < 10 -> security_status_message_record.security_id[security_status_message_at] = (security_status_message_base + 24 + security_status_message_at + 1) % 256; security_status_message_at = security_status_message_at + 1
  :: else -> break
  od;
  security_status_message_record.md_security_trading_status = (security_status_message_base + 34 + 1) % 256;
  security_status_message_record.md_sub_book_type = (security_status_message_base + 35 + 1) % 256;
  security_status_message_record.md_halt_reason = (security_status_message_base + 36 + 1) % 256;
  skip
}

/* Security Status Message to the wire, 37 bytes from where the cursor stands */
inline encode_security_status_message(security_status_message_record) {
  security_status_message_at = 0;
  do
  :: security_status_message_at < 8 -> wire[at] = security_status_message_record.transact_time[security_status_message_at]; at = at + 1; security_status_message_at = security_status_message_at + 1
  :: else -> break
  od;
  security_status_message_at = 0;
  do
  :: security_status_message_at < 8 -> wire[at] = security_status_message_record.appl_id[security_status_message_at]; at = at + 1; security_status_message_at = security_status_message_at + 1
  :: else -> break
  od;
  security_status_message_at = 0;
  do
  :: security_status_message_at < 8 -> wire[at] = security_status_message_record.appl_seq_no[security_status_message_at]; at = at + 1; security_status_message_at = security_status_message_at + 1
  :: else -> break
  od;
  security_status_message_at = 0;
  do
  :: security_status_message_at < 10 -> wire[at] = security_status_message_record.security_id[security_status_message_at]; at = at + 1; security_status_message_at = security_status_message_at + 1
  :: else -> break
  od;
  wire[at] = security_status_message_record.md_security_trading_status; at = at + 1;
  wire[at] = security_status_message_record.md_sub_book_type; at = at + 1;
  wire[at] = security_status_message_record.md_halt_reason; at = at + 1;
  skip
}

/* Security Status Message off the wire, 37 bytes from where the cursor stands */
inline decode_security_status_message(security_status_message_record) {
  security_status_message_at = 0;
  do
  :: security_status_message_at < 8 -> security_status_message_record.transact_time[security_status_message_at] = wire[at]; at = at + 1; security_status_message_at = security_status_message_at + 1
  :: else -> break
  od;
  security_status_message_at = 0;
  do
  :: security_status_message_at < 8 -> security_status_message_record.appl_id[security_status_message_at] = wire[at]; at = at + 1; security_status_message_at = security_status_message_at + 1
  :: else -> break
  od;
  security_status_message_at = 0;
  do
  :: security_status_message_at < 8 -> security_status_message_record.appl_seq_no[security_status_message_at] = wire[at]; at = at + 1; security_status_message_at = security_status_message_at + 1
  :: else -> break
  od;
  security_status_message_at = 0;
  do
  :: security_status_message_at < 10 -> security_status_message_record.security_id[security_status_message_at] = wire[at]; at = at + 1; security_status_message_at = security_status_message_at + 1
  :: else -> break
  od;
  security_status_message_record.md_security_trading_status = wire[at]; at = at + 1;
  security_status_message_record.md_sub_book_type = wire[at]; at = at + 1;
  security_status_message_record.md_halt_reason = wire[at]; at = at + 1;
  skip
}

/* what was read of Security Status Message is what was written, byte for byte */
inline equal_security_status_message(security_status_message_read, security_status_message_written) {
  security_status_message_at = 0;
  do
  :: security_status_message_at < 8 -> assert(security_status_message_read.transact_time[security_status_message_at] == security_status_message_written.transact_time[security_status_message_at]); security_status_message_at = security_status_message_at + 1
  :: else -> break
  od;
  security_status_message_at = 0;
  do
  :: security_status_message_at < 8 -> assert(security_status_message_read.appl_id[security_status_message_at] == security_status_message_written.appl_id[security_status_message_at]); security_status_message_at = security_status_message_at + 1
  :: else -> break
  od;
  security_status_message_at = 0;
  do
  :: security_status_message_at < 8 -> assert(security_status_message_read.appl_seq_no[security_status_message_at] == security_status_message_written.appl_seq_no[security_status_message_at]); security_status_message_at = security_status_message_at + 1
  :: else -> break
  od;
  security_status_message_at = 0;
  do
  :: security_status_message_at < 10 -> assert(security_status_message_read.security_id[security_status_message_at] == security_status_message_written.security_id[security_status_message_at]); security_status_message_at = security_status_message_at + 1
  :: else -> break
  od;
  assert(security_status_message_read.md_security_trading_status == security_status_message_written.md_security_trading_status);
  assert(security_status_message_read.md_sub_book_type == security_status_message_written.md_sub_book_type);
  assert(security_status_message_read.md_halt_reason == security_status_message_written.md_halt_reason);
  skip
}

/* ---- What spin checks -------------------------------------------------------- */

/* Sof Header: encoded, read back, and compared */
proctype check_sof_header() {
  SofHeader sof_header_sent;
  SofHeader sof_header_got;
  int pattern;

  if
  :: pattern = 0
  :: pattern = 1
  :: pattern = 2
  :: pattern = 3
  fi;

  if
  :: pattern == 0 -> fill_sof_header(sof_header_sent, 0)
  :: pattern == 1 -> fill_sof_header(sof_header_sent, 32)
  :: pattern == 2 -> fill_sof_header(sof_header_sent, 255)
  :: else -> ramp_sof_header(sof_header_sent, 0)
  fi;

  atomic {
    at = 0;
    encode_sof_header(sof_header_sent);
    assert(at == 6);
    at = 0;
    decode_sof_header(sof_header_got);
    assert(at == 6);
    equal_sof_header(sof_header_got, sof_header_sent)
  }
}

/* Sbe Header: encoded, read back, and compared */
proctype check_sbe_header() {
  SbeHeader sbe_header_sent;
  SbeHeader sbe_header_got;
  int pattern;

  if
  :: pattern = 0
  :: pattern = 1
  :: pattern = 2
  :: pattern = 3
  fi;

  if
  :: pattern == 0 -> fill_sbe_header(sbe_header_sent, 0)
  :: pattern == 1 -> fill_sbe_header(sbe_header_sent, 32)
  :: pattern == 2 -> fill_sbe_header(sbe_header_sent, 255)
  :: else -> ramp_sbe_header(sbe_header_sent, 0)
  fi;

  atomic {
    at = 0;
    encode_sbe_header(sbe_header_sent);
    assert(at == 12);
    at = 0;
    decode_sbe_header(sbe_header_got);
    assert(at == 12);
    equal_sbe_header(sbe_header_got, sbe_header_sent)
  }
}

/* Credentials: encoded, read back, and compared */
proctype check_credentials() {
  Credentials credentials_sent;
  Credentials credentials_got;
  int pattern;

  if
  :: pattern = 0
  :: pattern = 1
  :: pattern = 2
  :: pattern = 3
  fi;

  if
  :: pattern == 0 -> fill_credentials(credentials_sent, 0)
  :: pattern == 1 -> fill_credentials(credentials_sent, 32)
  :: pattern == 2 -> fill_credentials(credentials_sent, 255)
  :: else -> ramp_credentials(credentials_sent, 0)
  fi;

  atomic {
    at = 0;
    encode_credentials(credentials_sent);
    assert(at == 41);
    at = 0;
    decode_credentials(credentials_got);
    assert(at == 41);
    equal_credentials(credentials_got, credentials_sent)
  }
}

/* Negotiate Message: encoded, read back, and compared */
proctype check_negotiate_message() {
  NegotiateMessage negotiate_message_sent;
  NegotiateMessage negotiate_message_got;
  int pattern;

  if
  :: pattern = 0
  :: pattern = 1
  :: pattern = 2
  :: pattern = 3
  fi;

  if
  :: pattern == 0 -> fill_negotiate_message(negotiate_message_sent, 0)
  :: pattern == 1 -> fill_negotiate_message(negotiate_message_sent, 32)
  :: pattern == 2 -> fill_negotiate_message(negotiate_message_sent, 255)
  :: else -> ramp_negotiate_message(negotiate_message_sent, 0)
  fi;

  atomic {
    at = 0;
    encode_negotiate_message(negotiate_message_sent);
    assert(at == 71);
    at = 0;
    decode_negotiate_message(negotiate_message_got);
    assert(at == 71);
    equal_negotiate_message(negotiate_message_got, negotiate_message_sent)
  }
}

/* Establish Message: encoded, read back, and compared */
proctype check_establish_message() {
  EstablishMessage establish_message_sent;
  EstablishMessage establish_message_got;
  int pattern;

  if
  :: pattern = 0
  :: pattern = 1
  :: pattern = 2
  :: pattern = 3
  fi;

  if
  :: pattern == 0 -> fill_establish_message(establish_message_sent, 0)
  :: pattern == 1 -> fill_establish_message(establish_message_sent, 32)
  :: pattern == 2 -> fill_establish_message(establish_message_sent, 255)
  :: else -> ramp_establish_message(establish_message_sent, 0)
  fi;

  atomic {
    at = 0;
    encode_establish_message(establish_message_sent);
    assert(at == 33);
    at = 0;
    decode_establish_message(establish_message_got);
    assert(at == 33);
    equal_establish_message(establish_message_got, establish_message_sent)
  }
}

/* Heartbeat Message: encoded, read back, and compared */
proctype check_heartbeat_message() {
  HeartbeatMessage heartbeat_message_sent;
  HeartbeatMessage heartbeat_message_got;
  int pattern;

  if
  :: pattern = 0
  :: pattern = 1
  :: pattern = 2
  :: pattern = 3
  fi;

  if
  :: pattern == 0 -> fill_heartbeat_message(heartbeat_message_sent, 0)
  :: pattern == 1 -> fill_heartbeat_message(heartbeat_message_sent, 32)
  :: pattern == 2 -> fill_heartbeat_message(heartbeat_message_sent, 255)
  :: else -> ramp_heartbeat_message(heartbeat_message_sent, 0)
  fi;

  atomic {
    at = 0;
    encode_heartbeat_message(heartbeat_message_sent);
    assert(at == 1);
    at = 0;
    decode_heartbeat_message(heartbeat_message_got);
    assert(at == 1);
    equal_heartbeat_message(heartbeat_message_got, heartbeat_message_sent)
  }
}

/* Classification: encoded, read back, and compared */
proctype check_classification() {
  Classification classification_sent;
  Classification classification_got;
  int pattern;

  if
  :: pattern = 0
  :: pattern = 1
  :: pattern = 2
  :: pattern = 3
  fi;

  if
  :: pattern == 0 -> fill_classification(classification_sent, 0)
  :: pattern == 1 -> fill_classification(classification_sent, 32)
  :: pattern == 2 -> fill_classification(classification_sent, 255)
  :: else -> ramp_classification(classification_sent, 0)
  fi;

  atomic {
    at = 0;
    encode_classification(classification_sent);
    assert(at == 2);
    at = 0;
    decode_classification(classification_got);
    assert(at == 2);
    equal_classification(classification_got, classification_sent)
  }
}

/* Topic Message: encoded, read back, and compared */
proctype check_topic_message() {
  TopicMessage topic_message_sent;
  TopicMessage topic_message_got;
  int pattern;

  if
  :: pattern = 0
  :: pattern = 1
  :: pattern = 2
  :: pattern = 3
  fi;

  if
  :: pattern == 0 -> fill_topic_message(topic_message_sent, 0)
  :: pattern == 1 -> fill_topic_message(topic_message_sent, 32)
  :: pattern == 2 -> fill_topic_message(topic_message_sent, 255)
  :: else -> ramp_topic_message(topic_message_sent, 0)
  fi;

  atomic {
    at = 0;
    encode_topic_message(topic_message_sent);
    assert(at == 24);
    at = 0;
    decode_topic_message(topic_message_got);
    assert(at == 24);
    equal_topic_message(topic_message_got, topic_message_sent)
  }
}

/* Context Message: encoded, read back, and compared */
proctype check_context_message() {
  ContextMessage context_message_sent;
  ContextMessage context_message_got;
  int pattern;

  if
  :: pattern = 0
  :: pattern = 1
  :: pattern = 2
  :: pattern = 3
  fi;

  if
  :: pattern == 0 -> fill_context_message(context_message_sent, 0)
  :: pattern == 1 -> fill_context_message(context_message_sent, 32)
  :: pattern == 2 -> fill_context_message(context_message_sent, 255)
  :: else -> ramp_context_message(context_message_sent, 0)
  fi;

  atomic {
    at = 0;
    encode_context_message(context_message_sent);
    assert(at == 29);
    at = 0;
    decode_context_message(context_message_got);
    assert(at == 29);
    equal_context_message(context_message_got, context_message_sent)
  }
}

/* Finished Sending Message: encoded, read back, and compared */
proctype check_finished_sending_message() {
  FinishedSendingMessage finished_sending_message_sent;
  FinishedSendingMessage finished_sending_message_got;
  int pattern;

  if
  :: pattern = 0
  :: pattern = 1
  :: pattern = 2
  :: pattern = 3
  fi;

  if
  :: pattern == 0 -> fill_finished_sending_message(finished_sending_message_sent, 0)
  :: pattern == 1 -> fill_finished_sending_message(finished_sending_message_sent, 32)
  :: pattern == 2 -> fill_finished_sending_message(finished_sending_message_sent, 255)
  :: else -> ramp_finished_sending_message(finished_sending_message_sent, 0)
  fi;

  atomic {
    at = 0;
    encode_finished_sending_message(finished_sending_message_sent);
    assert(at == 29);
    at = 0;
    decode_finished_sending_message(finished_sending_message_got);
    assert(at == 29);
    equal_finished_sending_message(finished_sending_message_got, finished_sending_message_sent)
  }
}

/* Security Definition Request Message: encoded, read back, and compared */
proctype check_security_definition_request_message() {
  SecurityDefinitionRequestMessage security_definition_request_message_sent;
  SecurityDefinitionRequestMessage security_definition_request_message_got;
  int pattern;

  if
  :: pattern = 0
  :: pattern = 1
  :: pattern = 2
  :: pattern = 3
  fi;

  if
  :: pattern == 0 -> fill_security_definition_request_message(security_definition_request_message_sent, 0)
  :: pattern == 1 -> fill_security_definition_request_message(security_definition_request_message_sent, 32)
  :: pattern == 2 -> fill_security_definition_request_message(security_definition_request_message_sent, 255)
  :: else -> ramp_security_definition_request_message(security_definition_request_message_sent, 0)
  fi;

  atomic {
    at = 0;
    encode_security_definition_request_message(security_definition_request_message_sent);
    assert(at == 10);
    at = 0;
    decode_security_definition_request_message(security_definition_request_message_got);
    assert(at == 10);
    equal_security_definition_request_message(security_definition_request_message_got, security_definition_request_message_sent)
  }
}

/* Group Size Encoding: encoded, read back, and compared */
proctype check_group_size_encoding() {
  GroupSizeEncoding group_size_encoding_sent;
  GroupSizeEncoding group_size_encoding_got;
  int pattern;

  if
  :: pattern = 0
  :: pattern = 1
  :: pattern = 2
  :: pattern = 3
  fi;

  if
  :: pattern == 0 -> fill_group_size_encoding(group_size_encoding_sent, 0)
  :: pattern == 1 -> fill_group_size_encoding(group_size_encoding_sent, 32)
  :: pattern == 2 -> fill_group_size_encoding(group_size_encoding_sent, 255)
  :: else -> ramp_group_size_encoding(group_size_encoding_sent, 0)
  fi;

  atomic {
    at = 0;
    encode_group_size_encoding(group_size_encoding_sent);
    assert(at == 8);
    at = 0;
    decode_group_size_encoding(group_size_encoding_got);
    assert(at == 8);
    equal_group_size_encoding(group_size_encoding_got, group_size_encoding_sent)
  }
}

/* Security Status Message: encoded, read back, and compared */
proctype check_security_status_message() {
  SecurityStatusMessage security_status_message_sent;
  SecurityStatusMessage security_status_message_got;
  int pattern;

  if
  :: pattern = 0
  :: pattern = 1
  :: pattern = 2
  :: pattern = 3
  fi;

  if
  :: pattern == 0 -> fill_security_status_message(security_status_message_sent, 0)
  :: pattern == 1 -> fill_security_status_message(security_status_message_sent, 32)
  :: pattern == 2 -> fill_security_status_message(security_status_message_sent, 255)
  :: else -> ramp_security_status_message(security_status_message_sent, 0)
  fi;

  atomic {
    at = 0;
    encode_security_status_message(security_status_message_sent);
    assert(at == 37);
    at = 0;
    decode_security_status_message(security_status_message_got);
    assert(at == 37);
    equal_security_status_message(security_status_message_got, security_status_message_sent)
  }
}

/* one checking process, chosen nondeterministically, so every one of them runs */
init {
  if
  :: run check_sof_header()
  :: run check_sbe_header()
  :: run check_credentials()
  :: run check_negotiate_message()
  :: run check_establish_message()
  :: run check_heartbeat_message()
  :: run check_classification()
  :: run check_topic_message()
  :: run check_context_message()
  :: run check_finished_sending_message()
  :: run check_security_definition_request_message()
  :: run check_group_size_encoding()
  :: run check_security_status_message()
  fi
}
