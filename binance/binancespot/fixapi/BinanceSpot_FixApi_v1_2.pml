/*
 * Binance Fix Api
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
#define WIRE 20

/* the bytes a record is written to and read back from */
byte wire[WIRE];

/* where the next byte is written or read, so a nested record carries on from its holder */
int at;

/* ---- Simple Open Framing Header: 6 bytes ------------------------------------- */

/* Framing header so that FIX SBE servers and clients know the length of each message */
typedef SimpleOpenFramingHeader {
  byte message_length[4];
  byte encoding_type[2]
};

int simple_open_framing_header_at;

/* every byte of Simple Open Framing Header set to one value */
inline fill_simple_open_framing_header(simple_open_framing_header_record, simple_open_framing_header_value) {
  simple_open_framing_header_at = 0;
  do
  :: simple_open_framing_header_at < 4 -> simple_open_framing_header_record.message_length[simple_open_framing_header_at] = simple_open_framing_header_value; simple_open_framing_header_at = simple_open_framing_header_at + 1
  :: else -> break
  od;
  simple_open_framing_header_at = 0;
  do
  :: simple_open_framing_header_at < 2 -> simple_open_framing_header_record.encoding_type[simple_open_framing_header_at] = simple_open_framing_header_value; simple_open_framing_header_at = simple_open_framing_header_at + 1
  :: else -> break
  od;
  skip
}

/* each byte of Simple Open Framing Header set to where it lies, so a field read out of place says so */
inline ramp_simple_open_framing_header(simple_open_framing_header_record, simple_open_framing_header_base) {
  simple_open_framing_header_at = 0;
  do
  :: simple_open_framing_header_at < 4 -> simple_open_framing_header_record.message_length[simple_open_framing_header_at] = (simple_open_framing_header_base + 0 + simple_open_framing_header_at + 1) % 256; simple_open_framing_header_at = simple_open_framing_header_at + 1
  :: else -> break
  od;
  simple_open_framing_header_at = 0;
  do
  :: simple_open_framing_header_at < 2 -> simple_open_framing_header_record.encoding_type[simple_open_framing_header_at] = (simple_open_framing_header_base + 4 + simple_open_framing_header_at + 1) % 256; simple_open_framing_header_at = simple_open_framing_header_at + 1
  :: else -> break
  od;
  skip
}

/* Simple Open Framing Header to the wire, 6 bytes from where the cursor stands */
inline encode_simple_open_framing_header(simple_open_framing_header_record) {
  simple_open_framing_header_at = 0;
  do
  :: simple_open_framing_header_at < 4 -> wire[at] = simple_open_framing_header_record.message_length[simple_open_framing_header_at]; at = at + 1; simple_open_framing_header_at = simple_open_framing_header_at + 1
  :: else -> break
  od;
  simple_open_framing_header_at = 0;
  do
  :: simple_open_framing_header_at < 2 -> wire[at] = simple_open_framing_header_record.encoding_type[simple_open_framing_header_at]; at = at + 1; simple_open_framing_header_at = simple_open_framing_header_at + 1
  :: else -> break
  od;
  skip
}

/* Simple Open Framing Header off the wire, 6 bytes from where the cursor stands */
inline decode_simple_open_framing_header(simple_open_framing_header_record) {
  simple_open_framing_header_at = 0;
  do
  :: simple_open_framing_header_at < 4 -> simple_open_framing_header_record.message_length[simple_open_framing_header_at] = wire[at]; at = at + 1; simple_open_framing_header_at = simple_open_framing_header_at + 1
  :: else -> break
  od;
  simple_open_framing_header_at = 0;
  do
  :: simple_open_framing_header_at < 2 -> simple_open_framing_header_record.encoding_type[simple_open_framing_header_at] = wire[at]; at = at + 1; simple_open_framing_header_at = simple_open_framing_header_at + 1
  :: else -> break
  od;
  skip
}

/* what was read of Simple Open Framing Header is what was written, byte for byte */
inline equal_simple_open_framing_header(simple_open_framing_header_read, simple_open_framing_header_written) {
  simple_open_framing_header_at = 0;
  do
  :: simple_open_framing_header_at < 4 -> assert(simple_open_framing_header_read.message_length[simple_open_framing_header_at] == simple_open_framing_header_written.message_length[simple_open_framing_header_at]); simple_open_framing_header_at = simple_open_framing_header_at + 1
  :: else -> break
  od;
  simple_open_framing_header_at = 0;
  do
  :: simple_open_framing_header_at < 2 -> assert(simple_open_framing_header_read.encoding_type[simple_open_framing_header_at] == simple_open_framing_header_written.encoding_type[simple_open_framing_header_at]); simple_open_framing_header_at = simple_open_framing_header_at + 1
  :: else -> break
  od;
  skip
}

/* ---- Message Header: 20 bytes ------------------------------------------------ */

/* Template ID and length of message root */
typedef MessageHeader {
  byte block_length[2];
  byte template_id[2];
  byte schema_id[2];
  byte version[2];
  byte seq_num[4];
  byte sending_time[8]
};

int message_header_at;

/* every byte of Message Header set to one value */
inline fill_message_header(message_header_record, message_header_value) {
  message_header_at = 0;
  do
  :: message_header_at < 2 -> message_header_record.block_length[message_header_at] = message_header_value; message_header_at = message_header_at + 1
  :: else -> break
  od;
  message_header_at = 0;
  do
  :: message_header_at < 2 -> message_header_record.template_id[message_header_at] = message_header_value; message_header_at = message_header_at + 1
  :: else -> break
  od;
  message_header_at = 0;
  do
  :: message_header_at < 2 -> message_header_record.schema_id[message_header_at] = message_header_value; message_header_at = message_header_at + 1
  :: else -> break
  od;
  message_header_at = 0;
  do
  :: message_header_at < 2 -> message_header_record.version[message_header_at] = message_header_value; message_header_at = message_header_at + 1
  :: else -> break
  od;
  message_header_at = 0;
  do
  :: message_header_at < 4 -> message_header_record.seq_num[message_header_at] = message_header_value; message_header_at = message_header_at + 1
  :: else -> break
  od;
  message_header_at = 0;
  do
  :: message_header_at < 8 -> message_header_record.sending_time[message_header_at] = message_header_value; message_header_at = message_header_at + 1
  :: else -> break
  od;
  skip
}

/* each byte of Message Header set to where it lies, so a field read out of place says so */
inline ramp_message_header(message_header_record, message_header_base) {
  message_header_at = 0;
  do
  :: message_header_at < 2 -> message_header_record.block_length[message_header_at] = (message_header_base + 0 + message_header_at + 1) % 256; message_header_at = message_header_at + 1
  :: else -> break
  od;
  message_header_at = 0;
  do
  :: message_header_at < 2 -> message_header_record.template_id[message_header_at] = (message_header_base + 2 + message_header_at + 1) % 256; message_header_at = message_header_at + 1
  :: else -> break
  od;
  message_header_at = 0;
  do
  :: message_header_at < 2 -> message_header_record.schema_id[message_header_at] = (message_header_base + 4 + message_header_at + 1) % 256; message_header_at = message_header_at + 1
  :: else -> break
  od;
  message_header_at = 0;
  do
  :: message_header_at < 2 -> message_header_record.version[message_header_at] = (message_header_base + 6 + message_header_at + 1) % 256; message_header_at = message_header_at + 1
  :: else -> break
  od;
  message_header_at = 0;
  do
  :: message_header_at < 4 -> message_header_record.seq_num[message_header_at] = (message_header_base + 8 + message_header_at + 1) % 256; message_header_at = message_header_at + 1
  :: else -> break
  od;
  message_header_at = 0;
  do
  :: message_header_at < 8 -> message_header_record.sending_time[message_header_at] = (message_header_base + 12 + message_header_at + 1) % 256; message_header_at = message_header_at + 1
  :: else -> break
  od;
  skip
}

/* Message Header to the wire, 20 bytes from where the cursor stands */
inline encode_message_header(message_header_record) {
  message_header_at = 0;
  do
  :: message_header_at < 2 -> wire[at] = message_header_record.block_length[message_header_at]; at = at + 1; message_header_at = message_header_at + 1
  :: else -> break
  od;
  message_header_at = 0;
  do
  :: message_header_at < 2 -> wire[at] = message_header_record.template_id[message_header_at]; at = at + 1; message_header_at = message_header_at + 1
  :: else -> break
  od;
  message_header_at = 0;
  do
  :: message_header_at < 2 -> wire[at] = message_header_record.schema_id[message_header_at]; at = at + 1; message_header_at = message_header_at + 1
  :: else -> break
  od;
  message_header_at = 0;
  do
  :: message_header_at < 2 -> wire[at] = message_header_record.version[message_header_at]; at = at + 1; message_header_at = message_header_at + 1
  :: else -> break
  od;
  message_header_at = 0;
  do
  :: message_header_at < 4 -> wire[at] = message_header_record.seq_num[message_header_at]; at = at + 1; message_header_at = message_header_at + 1
  :: else -> break
  od;
  message_header_at = 0;
  do
  :: message_header_at < 8 -> wire[at] = message_header_record.sending_time[message_header_at]; at = at + 1; message_header_at = message_header_at + 1
  :: else -> break
  od;
  skip
}

/* Message Header off the wire, 20 bytes from where the cursor stands */
inline decode_message_header(message_header_record) {
  message_header_at = 0;
  do
  :: message_header_at < 2 -> message_header_record.block_length[message_header_at] = wire[at]; at = at + 1; message_header_at = message_header_at + 1
  :: else -> break
  od;
  message_header_at = 0;
  do
  :: message_header_at < 2 -> message_header_record.template_id[message_header_at] = wire[at]; at = at + 1; message_header_at = message_header_at + 1
  :: else -> break
  od;
  message_header_at = 0;
  do
  :: message_header_at < 2 -> message_header_record.schema_id[message_header_at] = wire[at]; at = at + 1; message_header_at = message_header_at + 1
  :: else -> break
  od;
  message_header_at = 0;
  do
  :: message_header_at < 2 -> message_header_record.version[message_header_at] = wire[at]; at = at + 1; message_header_at = message_header_at + 1
  :: else -> break
  od;
  message_header_at = 0;
  do
  :: message_header_at < 4 -> message_header_record.seq_num[message_header_at] = wire[at]; at = at + 1; message_header_at = message_header_at + 1
  :: else -> break
  od;
  message_header_at = 0;
  do
  :: message_header_at < 8 -> message_header_record.sending_time[message_header_at] = wire[at]; at = at + 1; message_header_at = message_header_at + 1
  :: else -> break
  od;
  skip
}

/* what was read of Message Header is what was written, byte for byte */
inline equal_message_header(message_header_read, message_header_written) {
  message_header_at = 0;
  do
  :: message_header_at < 2 -> assert(message_header_read.block_length[message_header_at] == message_header_written.block_length[message_header_at]); message_header_at = message_header_at + 1
  :: else -> break
  od;
  message_header_at = 0;
  do
  :: message_header_at < 2 -> assert(message_header_read.template_id[message_header_at] == message_header_written.template_id[message_header_at]); message_header_at = message_header_at + 1
  :: else -> break
  od;
  message_header_at = 0;
  do
  :: message_header_at < 2 -> assert(message_header_read.schema_id[message_header_at] == message_header_written.schema_id[message_header_at]); message_header_at = message_header_at + 1
  :: else -> break
  od;
  message_header_at = 0;
  do
  :: message_header_at < 2 -> assert(message_header_read.version[message_header_at] == message_header_written.version[message_header_at]); message_header_at = message_header_at + 1
  :: else -> break
  od;
  message_header_at = 0;
  do
  :: message_header_at < 4 -> assert(message_header_read.seq_num[message_header_at] == message_header_written.seq_num[message_header_at]); message_header_at = message_header_at + 1
  :: else -> break
  od;
  message_header_at = 0;
  do
  :: message_header_at < 8 -> assert(message_header_read.sending_time[message_header_at] == message_header_written.sending_time[message_header_at]); message_header_at = message_header_at + 1
  :: else -> break
  od;
  skip
}

/* ---- Small Group Size 16 Encoding: 3 bytes ----------------------------------- */

/* smallGroupSize16Encoding */
typedef SmallGroupSize16Encoding {
  byte block_length_uint_8;
  byte num_in_group_uint_16[2]
};

int small_group_size16_encoding_at;

/* every byte of Small Group Size 16 Encoding set to one value */
inline fill_small_group_size16_encoding(small_group_size16_encoding_record, small_group_size16_encoding_value) {
  small_group_size16_encoding_record.block_length_uint_8 = small_group_size16_encoding_value;
  small_group_size16_encoding_at = 0;
  do
  :: small_group_size16_encoding_at < 2 -> small_group_size16_encoding_record.num_in_group_uint_16[small_group_size16_encoding_at] = small_group_size16_encoding_value; small_group_size16_encoding_at = small_group_size16_encoding_at + 1
  :: else -> break
  od;
  skip
}

/* each byte of Small Group Size 16 Encoding set to where it lies, so a field read out of place says so */
inline ramp_small_group_size16_encoding(small_group_size16_encoding_record, small_group_size16_encoding_base) {
  small_group_size16_encoding_record.block_length_uint_8 = (small_group_size16_encoding_base + 0 + 1) % 256;
  small_group_size16_encoding_at = 0;
  do
  :: small_group_size16_encoding_at < 2 -> small_group_size16_encoding_record.num_in_group_uint_16[small_group_size16_encoding_at] = (small_group_size16_encoding_base + 1 + small_group_size16_encoding_at + 1) % 256; small_group_size16_encoding_at = small_group_size16_encoding_at + 1
  :: else -> break
  od;
  skip
}

/* Small Group Size 16 Encoding to the wire, 3 bytes from where the cursor stands */
inline encode_small_group_size16_encoding(small_group_size16_encoding_record) {
  wire[at] = small_group_size16_encoding_record.block_length_uint_8; at = at + 1;
  small_group_size16_encoding_at = 0;
  do
  :: small_group_size16_encoding_at < 2 -> wire[at] = small_group_size16_encoding_record.num_in_group_uint_16[small_group_size16_encoding_at]; at = at + 1; small_group_size16_encoding_at = small_group_size16_encoding_at + 1
  :: else -> break
  od;
  skip
}

/* Small Group Size 16 Encoding off the wire, 3 bytes from where the cursor stands */
inline decode_small_group_size16_encoding(small_group_size16_encoding_record) {
  small_group_size16_encoding_record.block_length_uint_8 = wire[at]; at = at + 1;
  small_group_size16_encoding_at = 0;
  do
  :: small_group_size16_encoding_at < 2 -> small_group_size16_encoding_record.num_in_group_uint_16[small_group_size16_encoding_at] = wire[at]; at = at + 1; small_group_size16_encoding_at = small_group_size16_encoding_at + 1
  :: else -> break
  od;
  skip
}

/* what was read of Small Group Size 16 Encoding is what was written, byte for byte */
inline equal_small_group_size16_encoding(small_group_size16_encoding_read, small_group_size16_encoding_written) {
  assert(small_group_size16_encoding_read.block_length_uint_8 == small_group_size16_encoding_written.block_length_uint_8);
  small_group_size16_encoding_at = 0;
  do
  :: small_group_size16_encoding_at < 2 -> assert(small_group_size16_encoding_read.num_in_group_uint_16[small_group_size16_encoding_at] == small_group_size16_encoding_written.num_in_group_uint_16[small_group_size16_encoding_at]); small_group_size16_encoding_at = small_group_size16_encoding_at + 1
  :: else -> break
  od;
  skip
}

/* ---- Group Size 8 Encoding: 3 bytes ------------------------------------------ */

/* groupSize8Encoding */
typedef GroupSize8Encoding {
  byte block_length_uint_16[2];
  byte num_in_group_uint_8
};

int group_size8_encoding_at;

/* every byte of Group Size 8 Encoding set to one value */
inline fill_group_size8_encoding(group_size8_encoding_record, group_size8_encoding_value) {
  group_size8_encoding_at = 0;
  do
  :: group_size8_encoding_at < 2 -> group_size8_encoding_record.block_length_uint_16[group_size8_encoding_at] = group_size8_encoding_value; group_size8_encoding_at = group_size8_encoding_at + 1
  :: else -> break
  od;
  group_size8_encoding_record.num_in_group_uint_8 = group_size8_encoding_value;
  skip
}

/* each byte of Group Size 8 Encoding set to where it lies, so a field read out of place says so */
inline ramp_group_size8_encoding(group_size8_encoding_record, group_size8_encoding_base) {
  group_size8_encoding_at = 0;
  do
  :: group_size8_encoding_at < 2 -> group_size8_encoding_record.block_length_uint_16[group_size8_encoding_at] = (group_size8_encoding_base + 0 + group_size8_encoding_at + 1) % 256; group_size8_encoding_at = group_size8_encoding_at + 1
  :: else -> break
  od;
  group_size8_encoding_record.num_in_group_uint_8 = (group_size8_encoding_base + 2 + 1) % 256;
  skip
}

/* Group Size 8 Encoding to the wire, 3 bytes from where the cursor stands */
inline encode_group_size8_encoding(group_size8_encoding_record) {
  group_size8_encoding_at = 0;
  do
  :: group_size8_encoding_at < 2 -> wire[at] = group_size8_encoding_record.block_length_uint_16[group_size8_encoding_at]; at = at + 1; group_size8_encoding_at = group_size8_encoding_at + 1
  :: else -> break
  od;
  wire[at] = group_size8_encoding_record.num_in_group_uint_8; at = at + 1;
  skip
}

/* Group Size 8 Encoding off the wire, 3 bytes from where the cursor stands */
inline decode_group_size8_encoding(group_size8_encoding_record) {
  group_size8_encoding_at = 0;
  do
  :: group_size8_encoding_at < 2 -> group_size8_encoding_record.block_length_uint_16[group_size8_encoding_at] = wire[at]; at = at + 1; group_size8_encoding_at = group_size8_encoding_at + 1
  :: else -> break
  od;
  group_size8_encoding_record.num_in_group_uint_8 = wire[at]; at = at + 1;
  skip
}

/* what was read of Group Size 8 Encoding is what was written, byte for byte */
inline equal_group_size8_encoding(group_size8_encoding_read, group_size8_encoding_written) {
  group_size8_encoding_at = 0;
  do
  :: group_size8_encoding_at < 2 -> assert(group_size8_encoding_read.block_length_uint_16[group_size8_encoding_at] == group_size8_encoding_written.block_length_uint_16[group_size8_encoding_at]); group_size8_encoding_at = group_size8_encoding_at + 1
  :: else -> break
  od;
  assert(group_size8_encoding_read.num_in_group_uint_8 == group_size8_encoding_written.num_in_group_uint_8);
  skip
}

/* ---- Small Group Size 8 Encoding: 2 bytes ------------------------------------ */

/* smallGroupSize8Encoding */
typedef SmallGroupSize8Encoding {
  byte block_length_uint_8;
  byte num_in_group_uint_8
};

/* every byte of Small Group Size 8 Encoding set to one value */
inline fill_small_group_size8_encoding(small_group_size8_encoding_record, small_group_size8_encoding_value) {
  small_group_size8_encoding_record.block_length_uint_8 = small_group_size8_encoding_value;
  small_group_size8_encoding_record.num_in_group_uint_8 = small_group_size8_encoding_value;
  skip
}

/* each byte of Small Group Size 8 Encoding set to where it lies, so a field read out of place says so */
inline ramp_small_group_size8_encoding(small_group_size8_encoding_record, small_group_size8_encoding_base) {
  small_group_size8_encoding_record.block_length_uint_8 = (small_group_size8_encoding_base + 0 + 1) % 256;
  small_group_size8_encoding_record.num_in_group_uint_8 = (small_group_size8_encoding_base + 1 + 1) % 256;
  skip
}

/* Small Group Size 8 Encoding to the wire, 2 bytes from where the cursor stands */
inline encode_small_group_size8_encoding(small_group_size8_encoding_record) {
  wire[at] = small_group_size8_encoding_record.block_length_uint_8; at = at + 1;
  wire[at] = small_group_size8_encoding_record.num_in_group_uint_8; at = at + 1;
  skip
}

/* Small Group Size 8 Encoding off the wire, 2 bytes from where the cursor stands */
inline decode_small_group_size8_encoding(small_group_size8_encoding_record) {
  small_group_size8_encoding_record.block_length_uint_8 = wire[at]; at = at + 1;
  small_group_size8_encoding_record.num_in_group_uint_8 = wire[at]; at = at + 1;
  skip
}

/* what was read of Small Group Size 8 Encoding is what was written, byte for byte */
inline equal_small_group_size8_encoding(small_group_size8_encoding_read, small_group_size8_encoding_written) {
  assert(small_group_size8_encoding_read.block_length_uint_8 == small_group_size8_encoding_written.block_length_uint_8);
  assert(small_group_size8_encoding_read.num_in_group_uint_8 == small_group_size8_encoding_written.num_in_group_uint_8);
  skip
}

/* ---- Group Size 16 Encoding: 4 bytes ----------------------------------------- */

/* groupSize16Encoding */
typedef GroupSize16Encoding {
  byte block_length_uint_16[2];
  byte num_in_group_uint_16[2]
};

int group_size16_encoding_at;

/* every byte of Group Size 16 Encoding set to one value */
inline fill_group_size16_encoding(group_size16_encoding_record, group_size16_encoding_value) {
  group_size16_encoding_at = 0;
  do
  :: group_size16_encoding_at < 2 -> group_size16_encoding_record.block_length_uint_16[group_size16_encoding_at] = group_size16_encoding_value; group_size16_encoding_at = group_size16_encoding_at + 1
  :: else -> break
  od;
  group_size16_encoding_at = 0;
  do
  :: group_size16_encoding_at < 2 -> group_size16_encoding_record.num_in_group_uint_16[group_size16_encoding_at] = group_size16_encoding_value; group_size16_encoding_at = group_size16_encoding_at + 1
  :: else -> break
  od;
  skip
}

/* each byte of Group Size 16 Encoding set to where it lies, so a field read out of place says so */
inline ramp_group_size16_encoding(group_size16_encoding_record, group_size16_encoding_base) {
  group_size16_encoding_at = 0;
  do
  :: group_size16_encoding_at < 2 -> group_size16_encoding_record.block_length_uint_16[group_size16_encoding_at] = (group_size16_encoding_base + 0 + group_size16_encoding_at + 1) % 256; group_size16_encoding_at = group_size16_encoding_at + 1
  :: else -> break
  od;
  group_size16_encoding_at = 0;
  do
  :: group_size16_encoding_at < 2 -> group_size16_encoding_record.num_in_group_uint_16[group_size16_encoding_at] = (group_size16_encoding_base + 2 + group_size16_encoding_at + 1) % 256; group_size16_encoding_at = group_size16_encoding_at + 1
  :: else -> break
  od;
  skip
}

/* Group Size 16 Encoding to the wire, 4 bytes from where the cursor stands */
inline encode_group_size16_encoding(group_size16_encoding_record) {
  group_size16_encoding_at = 0;
  do
  :: group_size16_encoding_at < 2 -> wire[at] = group_size16_encoding_record.block_length_uint_16[group_size16_encoding_at]; at = at + 1; group_size16_encoding_at = group_size16_encoding_at + 1
  :: else -> break
  od;
  group_size16_encoding_at = 0;
  do
  :: group_size16_encoding_at < 2 -> wire[at] = group_size16_encoding_record.num_in_group_uint_16[group_size16_encoding_at]; at = at + 1; group_size16_encoding_at = group_size16_encoding_at + 1
  :: else -> break
  od;
  skip
}

/* Group Size 16 Encoding off the wire, 4 bytes from where the cursor stands */
inline decode_group_size16_encoding(group_size16_encoding_record) {
  group_size16_encoding_at = 0;
  do
  :: group_size16_encoding_at < 2 -> group_size16_encoding_record.block_length_uint_16[group_size16_encoding_at] = wire[at]; at = at + 1; group_size16_encoding_at = group_size16_encoding_at + 1
  :: else -> break
  od;
  group_size16_encoding_at = 0;
  do
  :: group_size16_encoding_at < 2 -> group_size16_encoding_record.num_in_group_uint_16[group_size16_encoding_at] = wire[at]; at = at + 1; group_size16_encoding_at = group_size16_encoding_at + 1
  :: else -> break
  od;
  skip
}

/* what was read of Group Size 16 Encoding is what was written, byte for byte */
inline equal_group_size16_encoding(group_size16_encoding_read, group_size16_encoding_written) {
  group_size16_encoding_at = 0;
  do
  :: group_size16_encoding_at < 2 -> assert(group_size16_encoding_read.block_length_uint_16[group_size16_encoding_at] == group_size16_encoding_written.block_length_uint_16[group_size16_encoding_at]); group_size16_encoding_at = group_size16_encoding_at + 1
  :: else -> break
  od;
  group_size16_encoding_at = 0;
  do
  :: group_size16_encoding_at < 2 -> assert(group_size16_encoding_read.num_in_group_uint_16[group_size16_encoding_at] == group_size16_encoding_written.num_in_group_uint_16[group_size16_encoding_at]); group_size16_encoding_at = group_size16_encoding_at + 1
  :: else -> break
  od;
  skip
}

/* ---- Group Size 32 Encoding: 6 bytes ----------------------------------------- */

/* groupSize32Encoding */
typedef GroupSize32Encoding {
  byte block_length_uint_16[2];
  byte num_in_group_uint_32[4]
};

int group_size32_encoding_at;

/* every byte of Group Size 32 Encoding set to one value */
inline fill_group_size32_encoding(group_size32_encoding_record, group_size32_encoding_value) {
  group_size32_encoding_at = 0;
  do
  :: group_size32_encoding_at < 2 -> group_size32_encoding_record.block_length_uint_16[group_size32_encoding_at] = group_size32_encoding_value; group_size32_encoding_at = group_size32_encoding_at + 1
  :: else -> break
  od;
  group_size32_encoding_at = 0;
  do
  :: group_size32_encoding_at < 4 -> group_size32_encoding_record.num_in_group_uint_32[group_size32_encoding_at] = group_size32_encoding_value; group_size32_encoding_at = group_size32_encoding_at + 1
  :: else -> break
  od;
  skip
}

/* each byte of Group Size 32 Encoding set to where it lies, so a field read out of place says so */
inline ramp_group_size32_encoding(group_size32_encoding_record, group_size32_encoding_base) {
  group_size32_encoding_at = 0;
  do
  :: group_size32_encoding_at < 2 -> group_size32_encoding_record.block_length_uint_16[group_size32_encoding_at] = (group_size32_encoding_base + 0 + group_size32_encoding_at + 1) % 256; group_size32_encoding_at = group_size32_encoding_at + 1
  :: else -> break
  od;
  group_size32_encoding_at = 0;
  do
  :: group_size32_encoding_at < 4 -> group_size32_encoding_record.num_in_group_uint_32[group_size32_encoding_at] = (group_size32_encoding_base + 2 + group_size32_encoding_at + 1) % 256; group_size32_encoding_at = group_size32_encoding_at + 1
  :: else -> break
  od;
  skip
}

/* Group Size 32 Encoding to the wire, 6 bytes from where the cursor stands */
inline encode_group_size32_encoding(group_size32_encoding_record) {
  group_size32_encoding_at = 0;
  do
  :: group_size32_encoding_at < 2 -> wire[at] = group_size32_encoding_record.block_length_uint_16[group_size32_encoding_at]; at = at + 1; group_size32_encoding_at = group_size32_encoding_at + 1
  :: else -> break
  od;
  group_size32_encoding_at = 0;
  do
  :: group_size32_encoding_at < 4 -> wire[at] = group_size32_encoding_record.num_in_group_uint_32[group_size32_encoding_at]; at = at + 1; group_size32_encoding_at = group_size32_encoding_at + 1
  :: else -> break
  od;
  skip
}

/* Group Size 32 Encoding off the wire, 6 bytes from where the cursor stands */
inline decode_group_size32_encoding(group_size32_encoding_record) {
  group_size32_encoding_at = 0;
  do
  :: group_size32_encoding_at < 2 -> group_size32_encoding_record.block_length_uint_16[group_size32_encoding_at] = wire[at]; at = at + 1; group_size32_encoding_at = group_size32_encoding_at + 1
  :: else -> break
  od;
  group_size32_encoding_at = 0;
  do
  :: group_size32_encoding_at < 4 -> group_size32_encoding_record.num_in_group_uint_32[group_size32_encoding_at] = wire[at]; at = at + 1; group_size32_encoding_at = group_size32_encoding_at + 1
  :: else -> break
  od;
  skip
}

/* what was read of Group Size 32 Encoding is what was written, byte for byte */
inline equal_group_size32_encoding(group_size32_encoding_read, group_size32_encoding_written) {
  group_size32_encoding_at = 0;
  do
  :: group_size32_encoding_at < 2 -> assert(group_size32_encoding_read.block_length_uint_16[group_size32_encoding_at] == group_size32_encoding_written.block_length_uint_16[group_size32_encoding_at]); group_size32_encoding_at = group_size32_encoding_at + 1
  :: else -> break
  od;
  group_size32_encoding_at = 0;
  do
  :: group_size32_encoding_at < 4 -> assert(group_size32_encoding_read.num_in_group_uint_32[group_size32_encoding_at] == group_size32_encoding_written.num_in_group_uint_32[group_size32_encoding_at]); group_size32_encoding_at = group_size32_encoding_at + 1
  :: else -> break
  od;
  skip
}

/* ---- What spin checks -------------------------------------------------------- */

/* Simple Open Framing Header: encoded, read back, and compared */
proctype check_simple_open_framing_header() {
  SimpleOpenFramingHeader simple_open_framing_header_sent;
  SimpleOpenFramingHeader simple_open_framing_header_got;
  int pattern;

  if
  :: pattern = 0
  :: pattern = 1
  :: pattern = 2
  :: pattern = 3
  fi;

  if
  :: pattern == 0 -> fill_simple_open_framing_header(simple_open_framing_header_sent, 0)
  :: pattern == 1 -> fill_simple_open_framing_header(simple_open_framing_header_sent, 32)
  :: pattern == 2 -> fill_simple_open_framing_header(simple_open_framing_header_sent, 255)
  :: else -> ramp_simple_open_framing_header(simple_open_framing_header_sent, 0)
  fi;

  atomic {
    at = 0;
    encode_simple_open_framing_header(simple_open_framing_header_sent);
    assert(at == 6);
    at = 0;
    decode_simple_open_framing_header(simple_open_framing_header_got);
    assert(at == 6);
    equal_simple_open_framing_header(simple_open_framing_header_got, simple_open_framing_header_sent)
  }
}

/* Message Header: encoded, read back, and compared */
proctype check_message_header() {
  MessageHeader message_header_sent;
  MessageHeader message_header_got;
  int pattern;

  if
  :: pattern = 0
  :: pattern = 1
  :: pattern = 2
  :: pattern = 3
  fi;

  if
  :: pattern == 0 -> fill_message_header(message_header_sent, 0)
  :: pattern == 1 -> fill_message_header(message_header_sent, 32)
  :: pattern == 2 -> fill_message_header(message_header_sent, 255)
  :: else -> ramp_message_header(message_header_sent, 0)
  fi;

  atomic {
    at = 0;
    encode_message_header(message_header_sent);
    assert(at == 20);
    at = 0;
    decode_message_header(message_header_got);
    assert(at == 20);
    equal_message_header(message_header_got, message_header_sent)
  }
}

/* Small Group Size 16 Encoding: encoded, read back, and compared */
proctype check_small_group_size16_encoding() {
  SmallGroupSize16Encoding small_group_size16_encoding_sent;
  SmallGroupSize16Encoding small_group_size16_encoding_got;
  int pattern;

  if
  :: pattern = 0
  :: pattern = 1
  :: pattern = 2
  :: pattern = 3
  fi;

  if
  :: pattern == 0 -> fill_small_group_size16_encoding(small_group_size16_encoding_sent, 0)
  :: pattern == 1 -> fill_small_group_size16_encoding(small_group_size16_encoding_sent, 32)
  :: pattern == 2 -> fill_small_group_size16_encoding(small_group_size16_encoding_sent, 255)
  :: else -> ramp_small_group_size16_encoding(small_group_size16_encoding_sent, 0)
  fi;

  atomic {
    at = 0;
    encode_small_group_size16_encoding(small_group_size16_encoding_sent);
    assert(at == 3);
    at = 0;
    decode_small_group_size16_encoding(small_group_size16_encoding_got);
    assert(at == 3);
    equal_small_group_size16_encoding(small_group_size16_encoding_got, small_group_size16_encoding_sent)
  }
}

/* Group Size 8 Encoding: encoded, read back, and compared */
proctype check_group_size8_encoding() {
  GroupSize8Encoding group_size8_encoding_sent;
  GroupSize8Encoding group_size8_encoding_got;
  int pattern;

  if
  :: pattern = 0
  :: pattern = 1
  :: pattern = 2
  :: pattern = 3
  fi;

  if
  :: pattern == 0 -> fill_group_size8_encoding(group_size8_encoding_sent, 0)
  :: pattern == 1 -> fill_group_size8_encoding(group_size8_encoding_sent, 32)
  :: pattern == 2 -> fill_group_size8_encoding(group_size8_encoding_sent, 255)
  :: else -> ramp_group_size8_encoding(group_size8_encoding_sent, 0)
  fi;

  atomic {
    at = 0;
    encode_group_size8_encoding(group_size8_encoding_sent);
    assert(at == 3);
    at = 0;
    decode_group_size8_encoding(group_size8_encoding_got);
    assert(at == 3);
    equal_group_size8_encoding(group_size8_encoding_got, group_size8_encoding_sent)
  }
}

/* Small Group Size 8 Encoding: encoded, read back, and compared */
proctype check_small_group_size8_encoding() {
  SmallGroupSize8Encoding small_group_size8_encoding_sent;
  SmallGroupSize8Encoding small_group_size8_encoding_got;
  int pattern;

  if
  :: pattern = 0
  :: pattern = 1
  :: pattern = 2
  :: pattern = 3
  fi;

  if
  :: pattern == 0 -> fill_small_group_size8_encoding(small_group_size8_encoding_sent, 0)
  :: pattern == 1 -> fill_small_group_size8_encoding(small_group_size8_encoding_sent, 32)
  :: pattern == 2 -> fill_small_group_size8_encoding(small_group_size8_encoding_sent, 255)
  :: else -> ramp_small_group_size8_encoding(small_group_size8_encoding_sent, 0)
  fi;

  atomic {
    at = 0;
    encode_small_group_size8_encoding(small_group_size8_encoding_sent);
    assert(at == 2);
    at = 0;
    decode_small_group_size8_encoding(small_group_size8_encoding_got);
    assert(at == 2);
    equal_small_group_size8_encoding(small_group_size8_encoding_got, small_group_size8_encoding_sent)
  }
}

/* Group Size 16 Encoding: encoded, read back, and compared */
proctype check_group_size16_encoding() {
  GroupSize16Encoding group_size16_encoding_sent;
  GroupSize16Encoding group_size16_encoding_got;
  int pattern;

  if
  :: pattern = 0
  :: pattern = 1
  :: pattern = 2
  :: pattern = 3
  fi;

  if
  :: pattern == 0 -> fill_group_size16_encoding(group_size16_encoding_sent, 0)
  :: pattern == 1 -> fill_group_size16_encoding(group_size16_encoding_sent, 32)
  :: pattern == 2 -> fill_group_size16_encoding(group_size16_encoding_sent, 255)
  :: else -> ramp_group_size16_encoding(group_size16_encoding_sent, 0)
  fi;

  atomic {
    at = 0;
    encode_group_size16_encoding(group_size16_encoding_sent);
    assert(at == 4);
    at = 0;
    decode_group_size16_encoding(group_size16_encoding_got);
    assert(at == 4);
    equal_group_size16_encoding(group_size16_encoding_got, group_size16_encoding_sent)
  }
}

/* Group Size 32 Encoding: encoded, read back, and compared */
proctype check_group_size32_encoding() {
  GroupSize32Encoding group_size32_encoding_sent;
  GroupSize32Encoding group_size32_encoding_got;
  int pattern;

  if
  :: pattern = 0
  :: pattern = 1
  :: pattern = 2
  :: pattern = 3
  fi;

  if
  :: pattern == 0 -> fill_group_size32_encoding(group_size32_encoding_sent, 0)
  :: pattern == 1 -> fill_group_size32_encoding(group_size32_encoding_sent, 32)
  :: pattern == 2 -> fill_group_size32_encoding(group_size32_encoding_sent, 255)
  :: else -> ramp_group_size32_encoding(group_size32_encoding_sent, 0)
  fi;

  atomic {
    at = 0;
    encode_group_size32_encoding(group_size32_encoding_sent);
    assert(at == 6);
    at = 0;
    decode_group_size32_encoding(group_size32_encoding_got);
    assert(at == 6);
    equal_group_size32_encoding(group_size32_encoding_got, group_size32_encoding_sent)
  }
}

/* one checking process, chosen nondeterministically, so every one of them runs */
init {
  if
  :: run check_simple_open_framing_header()
  :: run check_message_header()
  :: run check_small_group_size16_encoding()
  :: run check_group_size8_encoding()
  :: run check_small_group_size8_encoding()
  :: run check_group_size16_encoding()
  :: run check_group_size32_encoding()
  fi
}
