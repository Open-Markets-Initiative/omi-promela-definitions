/*
 * Moscow Exchange ASTS Order Entry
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
 *   - a block whose stated length holds more than its fields
 *
 * License: MIT No Attribution
 */

/* ---- The wire ---------------------------------------------------------------- */

/* the widest record this protocol states, which is the most a check writes at once */
#define WIRE 136

/* the bytes a record is written to and read back from */
byte wire[WIRE];

/* where the next byte is written or read, so a nested record carries on from its holder */
int at;

/* ---- Sbe Header: 8 bytes ----------------------------------------------------- */

/* Message body length, message id, message scheme id and message scheme version */
typedef SbeHeader {
  byte block_length[2];
  byte template_id[2];
  byte schema_id[2];
  byte version[2]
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
  skip
}

/* Sbe Header to the wire, 8 bytes from where the cursor stands */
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
  skip
}

/* Sbe Header off the wire, 8 bytes from where the cursor stands */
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
  skip
}

/* ---- Sequence Message: 16 bytes ---------------------------------------------- */

/* SequenceMessage */
typedef SequenceMessage {
  byte sending_time[8];
  byte next_seq_no_optional[8]
};

int sequence_message_at;

/* every byte of Sequence Message set to one value */
inline fill_sequence_message(sequence_message_record, sequence_message_value) {
  sequence_message_at = 0;
  do
  :: sequence_message_at < 8 -> sequence_message_record.sending_time[sequence_message_at] = sequence_message_value; sequence_message_at = sequence_message_at + 1
  :: else -> break
  od;
  sequence_message_at = 0;
  do
  :: sequence_message_at < 8 -> sequence_message_record.next_seq_no_optional[sequence_message_at] = sequence_message_value; sequence_message_at = sequence_message_at + 1
  :: else -> break
  od;
  skip
}

/* each byte of Sequence Message set to where it lies, so a field read out of place says so */
inline ramp_sequence_message(sequence_message_record, sequence_message_base) {
  sequence_message_at = 0;
  do
  :: sequence_message_at < 8 -> sequence_message_record.sending_time[sequence_message_at] = (sequence_message_base + 0 + sequence_message_at + 1) % 256; sequence_message_at = sequence_message_at + 1
  :: else -> break
  od;
  sequence_message_at = 0;
  do
  :: sequence_message_at < 8 -> sequence_message_record.next_seq_no_optional[sequence_message_at] = (sequence_message_base + 8 + sequence_message_at + 1) % 256; sequence_message_at = sequence_message_at + 1
  :: else -> break
  od;
  skip
}

/* Sequence Message to the wire, 16 bytes from where the cursor stands */
inline encode_sequence_message(sequence_message_record) {
  sequence_message_at = 0;
  do
  :: sequence_message_at < 8 -> wire[at] = sequence_message_record.sending_time[sequence_message_at]; at = at + 1; sequence_message_at = sequence_message_at + 1
  :: else -> break
  od;
  sequence_message_at = 0;
  do
  :: sequence_message_at < 8 -> wire[at] = sequence_message_record.next_seq_no_optional[sequence_message_at]; at = at + 1; sequence_message_at = sequence_message_at + 1
  :: else -> break
  od;
  skip
}

/* Sequence Message off the wire, 16 bytes from where the cursor stands */
inline decode_sequence_message(sequence_message_record) {
  sequence_message_at = 0;
  do
  :: sequence_message_at < 8 -> sequence_message_record.sending_time[sequence_message_at] = wire[at]; at = at + 1; sequence_message_at = sequence_message_at + 1
  :: else -> break
  od;
  sequence_message_at = 0;
  do
  :: sequence_message_at < 8 -> sequence_message_record.next_seq_no_optional[sequence_message_at] = wire[at]; at = at + 1; sequence_message_at = sequence_message_at + 1
  :: else -> break
  od;
  skip
}

/* what was read of Sequence Message is what was written, byte for byte */
inline equal_sequence_message(sequence_message_read, sequence_message_written) {
  sequence_message_at = 0;
  do
  :: sequence_message_at < 8 -> assert(sequence_message_read.sending_time[sequence_message_at] == sequence_message_written.sending_time[sequence_message_at]); sequence_message_at = sequence_message_at + 1
  :: else -> break
  od;
  sequence_message_at = 0;
  do
  :: sequence_message_at < 8 -> assert(sequence_message_read.next_seq_no_optional[sequence_message_at] == sequence_message_written.next_seq_no_optional[sequence_message_at]); sequence_message_at = sequence_message_at + 1
  :: else -> break
  od;
  skip
}

/* ---- Retransmit Request Message: 20 bytes ------------------------------------ */

/* RetransmitRequestMessage */
typedef RetransmitRequestMessage {
  byte sending_time[8];
  byte begin_seq_no[8];
  byte count[4]
};

int retransmit_request_message_at;

/* every byte of Retransmit Request Message set to one value */
inline fill_retransmit_request_message(retransmit_request_message_record, retransmit_request_message_value) {
  retransmit_request_message_at = 0;
  do
  :: retransmit_request_message_at < 8 -> retransmit_request_message_record.sending_time[retransmit_request_message_at] = retransmit_request_message_value; retransmit_request_message_at = retransmit_request_message_at + 1
  :: else -> break
  od;
  retransmit_request_message_at = 0;
  do
  :: retransmit_request_message_at < 8 -> retransmit_request_message_record.begin_seq_no[retransmit_request_message_at] = retransmit_request_message_value; retransmit_request_message_at = retransmit_request_message_at + 1
  :: else -> break
  od;
  retransmit_request_message_at = 0;
  do
  :: retransmit_request_message_at < 4 -> retransmit_request_message_record.count[retransmit_request_message_at] = retransmit_request_message_value; retransmit_request_message_at = retransmit_request_message_at + 1
  :: else -> break
  od;
  skip
}

/* each byte of Retransmit Request Message set to where it lies, so a field read out of place says so */
inline ramp_retransmit_request_message(retransmit_request_message_record, retransmit_request_message_base) {
  retransmit_request_message_at = 0;
  do
  :: retransmit_request_message_at < 8 -> retransmit_request_message_record.sending_time[retransmit_request_message_at] = (retransmit_request_message_base + 0 + retransmit_request_message_at + 1) % 256; retransmit_request_message_at = retransmit_request_message_at + 1
  :: else -> break
  od;
  retransmit_request_message_at = 0;
  do
  :: retransmit_request_message_at < 8 -> retransmit_request_message_record.begin_seq_no[retransmit_request_message_at] = (retransmit_request_message_base + 8 + retransmit_request_message_at + 1) % 256; retransmit_request_message_at = retransmit_request_message_at + 1
  :: else -> break
  od;
  retransmit_request_message_at = 0;
  do
  :: retransmit_request_message_at < 4 -> retransmit_request_message_record.count[retransmit_request_message_at] = (retransmit_request_message_base + 16 + retransmit_request_message_at + 1) % 256; retransmit_request_message_at = retransmit_request_message_at + 1
  :: else -> break
  od;
  skip
}

/* Retransmit Request Message to the wire, 20 bytes from where the cursor stands */
inline encode_retransmit_request_message(retransmit_request_message_record) {
  retransmit_request_message_at = 0;
  do
  :: retransmit_request_message_at < 8 -> wire[at] = retransmit_request_message_record.sending_time[retransmit_request_message_at]; at = at + 1; retransmit_request_message_at = retransmit_request_message_at + 1
  :: else -> break
  od;
  retransmit_request_message_at = 0;
  do
  :: retransmit_request_message_at < 8 -> wire[at] = retransmit_request_message_record.begin_seq_no[retransmit_request_message_at]; at = at + 1; retransmit_request_message_at = retransmit_request_message_at + 1
  :: else -> break
  od;
  retransmit_request_message_at = 0;
  do
  :: retransmit_request_message_at < 4 -> wire[at] = retransmit_request_message_record.count[retransmit_request_message_at]; at = at + 1; retransmit_request_message_at = retransmit_request_message_at + 1
  :: else -> break
  od;
  skip
}

/* Retransmit Request Message off the wire, 20 bytes from where the cursor stands */
inline decode_retransmit_request_message(retransmit_request_message_record) {
  retransmit_request_message_at = 0;
  do
  :: retransmit_request_message_at < 8 -> retransmit_request_message_record.sending_time[retransmit_request_message_at] = wire[at]; at = at + 1; retransmit_request_message_at = retransmit_request_message_at + 1
  :: else -> break
  od;
  retransmit_request_message_at = 0;
  do
  :: retransmit_request_message_at < 8 -> retransmit_request_message_record.begin_seq_no[retransmit_request_message_at] = wire[at]; at = at + 1; retransmit_request_message_at = retransmit_request_message_at + 1
  :: else -> break
  od;
  retransmit_request_message_at = 0;
  do
  :: retransmit_request_message_at < 4 -> retransmit_request_message_record.count[retransmit_request_message_at] = wire[at]; at = at + 1; retransmit_request_message_at = retransmit_request_message_at + 1
  :: else -> break
  od;
  skip
}

/* what was read of Retransmit Request Message is what was written, byte for byte */
inline equal_retransmit_request_message(retransmit_request_message_read, retransmit_request_message_written) {
  retransmit_request_message_at = 0;
  do
  :: retransmit_request_message_at < 8 -> assert(retransmit_request_message_read.sending_time[retransmit_request_message_at] == retransmit_request_message_written.sending_time[retransmit_request_message_at]); retransmit_request_message_at = retransmit_request_message_at + 1
  :: else -> break
  od;
  retransmit_request_message_at = 0;
  do
  :: retransmit_request_message_at < 8 -> assert(retransmit_request_message_read.begin_seq_no[retransmit_request_message_at] == retransmit_request_message_written.begin_seq_no[retransmit_request_message_at]); retransmit_request_message_at = retransmit_request_message_at + 1
  :: else -> break
  od;
  retransmit_request_message_at = 0;
  do
  :: retransmit_request_message_at < 4 -> assert(retransmit_request_message_read.count[retransmit_request_message_at] == retransmit_request_message_written.count[retransmit_request_message_at]); retransmit_request_message_at = retransmit_request_message_at + 1
  :: else -> break
  od;
  skip
}

/* ---- Terminate Message: 9 bytes ---------------------------------------------- */

/* TerminateMessage */
typedef TerminateMessage {
  byte sending_time[8];
  byte termination_code
};

int terminate_message_at;

/* every byte of Terminate Message set to one value */
inline fill_terminate_message(terminate_message_record, terminate_message_value) {
  terminate_message_at = 0;
  do
  :: terminate_message_at < 8 -> terminate_message_record.sending_time[terminate_message_at] = terminate_message_value; terminate_message_at = terminate_message_at + 1
  :: else -> break
  od;
  terminate_message_record.termination_code = terminate_message_value;
  skip
}

/* each byte of Terminate Message set to where it lies, so a field read out of place says so */
inline ramp_terminate_message(terminate_message_record, terminate_message_base) {
  terminate_message_at = 0;
  do
  :: terminate_message_at < 8 -> terminate_message_record.sending_time[terminate_message_at] = (terminate_message_base + 0 + terminate_message_at + 1) % 256; terminate_message_at = terminate_message_at + 1
  :: else -> break
  od;
  terminate_message_record.termination_code = (terminate_message_base + 8 + 1) % 256;
  skip
}

/* Terminate Message to the wire, 9 bytes from where the cursor stands */
inline encode_terminate_message(terminate_message_record) {
  terminate_message_at = 0;
  do
  :: terminate_message_at < 8 -> wire[at] = terminate_message_record.sending_time[terminate_message_at]; at = at + 1; terminate_message_at = terminate_message_at + 1
  :: else -> break
  od;
  wire[at] = terminate_message_record.termination_code; at = at + 1;
  skip
}

/* Terminate Message off the wire, 9 bytes from where the cursor stands */
inline decode_terminate_message(terminate_message_record) {
  terminate_message_at = 0;
  do
  :: terminate_message_at < 8 -> terminate_message_record.sending_time[terminate_message_at] = wire[at]; at = at + 1; terminate_message_at = terminate_message_at + 1
  :: else -> break
  od;
  terminate_message_record.termination_code = wire[at]; at = at + 1;
  skip
}

/* what was read of Terminate Message is what was written, byte for byte */
inline equal_terminate_message(terminate_message_read, terminate_message_written) {
  terminate_message_at = 0;
  do
  :: terminate_message_at < 8 -> assert(terminate_message_read.sending_time[terminate_message_at] == terminate_message_written.sending_time[terminate_message_at]); terminate_message_at = terminate_message_at + 1
  :: else -> break
  od;
  assert(terminate_message_read.termination_code == terminate_message_written.termination_code);
  skip
}

/* ---- Establish Message: 30 bytes --------------------------------------------- */

/* EstablishMessage */
typedef EstablishMessage {
  byte sending_time[8];
  byte keep_alive_interval[2];
  byte username[12];
  byte password[8]
};

int establish_message_at;

/* every byte of Establish Message set to one value */
inline fill_establish_message(establish_message_record, establish_message_value) {
  establish_message_at = 0;
  do
  :: establish_message_at < 8 -> establish_message_record.sending_time[establish_message_at] = establish_message_value; establish_message_at = establish_message_at + 1
  :: else -> break
  od;
  establish_message_at = 0;
  do
  :: establish_message_at < 2 -> establish_message_record.keep_alive_interval[establish_message_at] = establish_message_value; establish_message_at = establish_message_at + 1
  :: else -> break
  od;
  establish_message_at = 0;
  do
  :: establish_message_at < 12 -> establish_message_record.username[establish_message_at] = establish_message_value; establish_message_at = establish_message_at + 1
  :: else -> break
  od;
  establish_message_at = 0;
  do
  :: establish_message_at < 8 -> establish_message_record.password[establish_message_at] = establish_message_value; establish_message_at = establish_message_at + 1
  :: else -> break
  od;
  skip
}

/* each byte of Establish Message set to where it lies, so a field read out of place says so */
inline ramp_establish_message(establish_message_record, establish_message_base) {
  establish_message_at = 0;
  do
  :: establish_message_at < 8 -> establish_message_record.sending_time[establish_message_at] = (establish_message_base + 0 + establish_message_at + 1) % 256; establish_message_at = establish_message_at + 1
  :: else -> break
  od;
  establish_message_at = 0;
  do
  :: establish_message_at < 2 -> establish_message_record.keep_alive_interval[establish_message_at] = (establish_message_base + 8 + establish_message_at + 1) % 256; establish_message_at = establish_message_at + 1
  :: else -> break
  od;
  establish_message_at = 0;
  do
  :: establish_message_at < 12 -> establish_message_record.username[establish_message_at] = (establish_message_base + 10 + establish_message_at + 1) % 256; establish_message_at = establish_message_at + 1
  :: else -> break
  od;
  establish_message_at = 0;
  do
  :: establish_message_at < 8 -> establish_message_record.password[establish_message_at] = (establish_message_base + 22 + establish_message_at + 1) % 256; establish_message_at = establish_message_at + 1
  :: else -> break
  od;
  skip
}

/* Establish Message to the wire, 30 bytes from where the cursor stands */
inline encode_establish_message(establish_message_record) {
  establish_message_at = 0;
  do
  :: establish_message_at < 8 -> wire[at] = establish_message_record.sending_time[establish_message_at]; at = at + 1; establish_message_at = establish_message_at + 1
  :: else -> break
  od;
  establish_message_at = 0;
  do
  :: establish_message_at < 2 -> wire[at] = establish_message_record.keep_alive_interval[establish_message_at]; at = at + 1; establish_message_at = establish_message_at + 1
  :: else -> break
  od;
  establish_message_at = 0;
  do
  :: establish_message_at < 12 -> wire[at] = establish_message_record.username[establish_message_at]; at = at + 1; establish_message_at = establish_message_at + 1
  :: else -> break
  od;
  establish_message_at = 0;
  do
  :: establish_message_at < 8 -> wire[at] = establish_message_record.password[establish_message_at]; at = at + 1; establish_message_at = establish_message_at + 1
  :: else -> break
  od;
  skip
}

/* Establish Message off the wire, 30 bytes from where the cursor stands */
inline decode_establish_message(establish_message_record) {
  establish_message_at = 0;
  do
  :: establish_message_at < 8 -> establish_message_record.sending_time[establish_message_at] = wire[at]; at = at + 1; establish_message_at = establish_message_at + 1
  :: else -> break
  od;
  establish_message_at = 0;
  do
  :: establish_message_at < 2 -> establish_message_record.keep_alive_interval[establish_message_at] = wire[at]; at = at + 1; establish_message_at = establish_message_at + 1
  :: else -> break
  od;
  establish_message_at = 0;
  do
  :: establish_message_at < 12 -> establish_message_record.username[establish_message_at] = wire[at]; at = at + 1; establish_message_at = establish_message_at + 1
  :: else -> break
  od;
  establish_message_at = 0;
  do
  :: establish_message_at < 8 -> establish_message_record.password[establish_message_at] = wire[at]; at = at + 1; establish_message_at = establish_message_at + 1
  :: else -> break
  od;
  skip
}

/* what was read of Establish Message is what was written, byte for byte */
inline equal_establish_message(establish_message_read, establish_message_written) {
  establish_message_at = 0;
  do
  :: establish_message_at < 8 -> assert(establish_message_read.sending_time[establish_message_at] == establish_message_written.sending_time[establish_message_at]); establish_message_at = establish_message_at + 1
  :: else -> break
  od;
  establish_message_at = 0;
  do
  :: establish_message_at < 2 -> assert(establish_message_read.keep_alive_interval[establish_message_at] == establish_message_written.keep_alive_interval[establish_message_at]); establish_message_at = establish_message_at + 1
  :: else -> break
  od;
  establish_message_at = 0;
  do
  :: establish_message_at < 12 -> assert(establish_message_read.username[establish_message_at] == establish_message_written.username[establish_message_at]); establish_message_at = establish_message_at + 1
  :: else -> break
  od;
  establish_message_at = 0;
  do
  :: establish_message_at < 8 -> assert(establish_message_read.password[establish_message_at] == establish_message_written.password[establish_message_at]); establish_message_at = establish_message_at + 1
  :: else -> break
  od;
  skip
}

/* ---- Change Password Message: 24 bytes --------------------------------------- */

/* ChangePasswordMessage */
typedef ChangePasswordMessage {
  byte sending_time[8];
  byte password[8];
  byte new_password[8]
};

int change_password_message_at;

/* every byte of Change Password Message set to one value */
inline fill_change_password_message(change_password_message_record, change_password_message_value) {
  change_password_message_at = 0;
  do
  :: change_password_message_at < 8 -> change_password_message_record.sending_time[change_password_message_at] = change_password_message_value; change_password_message_at = change_password_message_at + 1
  :: else -> break
  od;
  change_password_message_at = 0;
  do
  :: change_password_message_at < 8 -> change_password_message_record.password[change_password_message_at] = change_password_message_value; change_password_message_at = change_password_message_at + 1
  :: else -> break
  od;
  change_password_message_at = 0;
  do
  :: change_password_message_at < 8 -> change_password_message_record.new_password[change_password_message_at] = change_password_message_value; change_password_message_at = change_password_message_at + 1
  :: else -> break
  od;
  skip
}

/* each byte of Change Password Message set to where it lies, so a field read out of place says so */
inline ramp_change_password_message(change_password_message_record, change_password_message_base) {
  change_password_message_at = 0;
  do
  :: change_password_message_at < 8 -> change_password_message_record.sending_time[change_password_message_at] = (change_password_message_base + 0 + change_password_message_at + 1) % 256; change_password_message_at = change_password_message_at + 1
  :: else -> break
  od;
  change_password_message_at = 0;
  do
  :: change_password_message_at < 8 -> change_password_message_record.password[change_password_message_at] = (change_password_message_base + 8 + change_password_message_at + 1) % 256; change_password_message_at = change_password_message_at + 1
  :: else -> break
  od;
  change_password_message_at = 0;
  do
  :: change_password_message_at < 8 -> change_password_message_record.new_password[change_password_message_at] = (change_password_message_base + 16 + change_password_message_at + 1) % 256; change_password_message_at = change_password_message_at + 1
  :: else -> break
  od;
  skip
}

/* Change Password Message to the wire, 24 bytes from where the cursor stands */
inline encode_change_password_message(change_password_message_record) {
  change_password_message_at = 0;
  do
  :: change_password_message_at < 8 -> wire[at] = change_password_message_record.sending_time[change_password_message_at]; at = at + 1; change_password_message_at = change_password_message_at + 1
  :: else -> break
  od;
  change_password_message_at = 0;
  do
  :: change_password_message_at < 8 -> wire[at] = change_password_message_record.password[change_password_message_at]; at = at + 1; change_password_message_at = change_password_message_at + 1
  :: else -> break
  od;
  change_password_message_at = 0;
  do
  :: change_password_message_at < 8 -> wire[at] = change_password_message_record.new_password[change_password_message_at]; at = at + 1; change_password_message_at = change_password_message_at + 1
  :: else -> break
  od;
  skip
}

/* Change Password Message off the wire, 24 bytes from where the cursor stands */
inline decode_change_password_message(change_password_message_record) {
  change_password_message_at = 0;
  do
  :: change_password_message_at < 8 -> change_password_message_record.sending_time[change_password_message_at] = wire[at]; at = at + 1; change_password_message_at = change_password_message_at + 1
  :: else -> break
  od;
  change_password_message_at = 0;
  do
  :: change_password_message_at < 8 -> change_password_message_record.password[change_password_message_at] = wire[at]; at = at + 1; change_password_message_at = change_password_message_at + 1
  :: else -> break
  od;
  change_password_message_at = 0;
  do
  :: change_password_message_at < 8 -> change_password_message_record.new_password[change_password_message_at] = wire[at]; at = at + 1; change_password_message_at = change_password_message_at + 1
  :: else -> break
  od;
  skip
}

/* what was read of Change Password Message is what was written, byte for byte */
inline equal_change_password_message(change_password_message_read, change_password_message_written) {
  change_password_message_at = 0;
  do
  :: change_password_message_at < 8 -> assert(change_password_message_read.sending_time[change_password_message_at] == change_password_message_written.sending_time[change_password_message_at]); change_password_message_at = change_password_message_at + 1
  :: else -> break
  od;
  change_password_message_at = 0;
  do
  :: change_password_message_at < 8 -> assert(change_password_message_read.password[change_password_message_at] == change_password_message_written.password[change_password_message_at]); change_password_message_at = change_password_message_at + 1
  :: else -> break
  od;
  change_password_message_at = 0;
  do
  :: change_password_message_at < 8 -> assert(change_password_message_read.new_password[change_password_message_at] == change_password_message_written.new_password[change_password_message_at]); change_password_message_at = change_password_message_at + 1
  :: else -> break
  od;
  skip
}

/* ---- New Order Single Message: 136 bytes ------------------------------------- */

/* NewOrderSingleMessage */
typedef NewOrderSingleMessage {
  byte sending_time[8];
  byte cl_ord_id[8];
  byte effective_time[8];
  byte price[8];
  byte order_qty[8];
  byte max_floor[8];
  byte cash_order_qty[8];
  byte side;
  byte ord_type;
  byte max_price_levels;
  byte time_in_force_optional;
  byte order_restriction_optional;
  byte trade_thru_time;
  byte liquidity_type;
  byte account[12];
  byte secondary_cl_ord_id[12];
  byte client_code[12];
  byte board[4];
  byte symbol[12];
  byte broker_ref[20];
  byte compliance_id
};

int new_order_single_message_at;

/* every byte of New Order Single Message set to one value */
inline fill_new_order_single_message(new_order_single_message_record, new_order_single_message_value) {
  new_order_single_message_at = 0;
  do
  :: new_order_single_message_at < 8 -> new_order_single_message_record.sending_time[new_order_single_message_at] = new_order_single_message_value; new_order_single_message_at = new_order_single_message_at + 1
  :: else -> break
  od;
  new_order_single_message_at = 0;
  do
  :: new_order_single_message_at < 8 -> new_order_single_message_record.cl_ord_id[new_order_single_message_at] = new_order_single_message_value; new_order_single_message_at = new_order_single_message_at + 1
  :: else -> break
  od;
  new_order_single_message_at = 0;
  do
  :: new_order_single_message_at < 8 -> new_order_single_message_record.effective_time[new_order_single_message_at] = new_order_single_message_value; new_order_single_message_at = new_order_single_message_at + 1
  :: else -> break
  od;
  new_order_single_message_at = 0;
  do
  :: new_order_single_message_at < 8 -> new_order_single_message_record.price[new_order_single_message_at] = new_order_single_message_value; new_order_single_message_at = new_order_single_message_at + 1
  :: else -> break
  od;
  new_order_single_message_at = 0;
  do
  :: new_order_single_message_at < 8 -> new_order_single_message_record.order_qty[new_order_single_message_at] = new_order_single_message_value; new_order_single_message_at = new_order_single_message_at + 1
  :: else -> break
  od;
  new_order_single_message_at = 0;
  do
  :: new_order_single_message_at < 8 -> new_order_single_message_record.max_floor[new_order_single_message_at] = new_order_single_message_value; new_order_single_message_at = new_order_single_message_at + 1
  :: else -> break
  od;
  new_order_single_message_at = 0;
  do
  :: new_order_single_message_at < 8 -> new_order_single_message_record.cash_order_qty[new_order_single_message_at] = new_order_single_message_value; new_order_single_message_at = new_order_single_message_at + 1
  :: else -> break
  od;
  new_order_single_message_record.side = new_order_single_message_value;
  new_order_single_message_record.ord_type = new_order_single_message_value;
  new_order_single_message_record.max_price_levels = new_order_single_message_value;
  new_order_single_message_record.time_in_force_optional = new_order_single_message_value;
  new_order_single_message_record.order_restriction_optional = new_order_single_message_value;
  new_order_single_message_record.trade_thru_time = new_order_single_message_value;
  new_order_single_message_record.liquidity_type = new_order_single_message_value;
  new_order_single_message_at = 0;
  do
  :: new_order_single_message_at < 12 -> new_order_single_message_record.account[new_order_single_message_at] = new_order_single_message_value; new_order_single_message_at = new_order_single_message_at + 1
  :: else -> break
  od;
  new_order_single_message_at = 0;
  do
  :: new_order_single_message_at < 12 -> new_order_single_message_record.secondary_cl_ord_id[new_order_single_message_at] = new_order_single_message_value; new_order_single_message_at = new_order_single_message_at + 1
  :: else -> break
  od;
  new_order_single_message_at = 0;
  do
  :: new_order_single_message_at < 12 -> new_order_single_message_record.client_code[new_order_single_message_at] = new_order_single_message_value; new_order_single_message_at = new_order_single_message_at + 1
  :: else -> break
  od;
  new_order_single_message_at = 0;
  do
  :: new_order_single_message_at < 4 -> new_order_single_message_record.board[new_order_single_message_at] = new_order_single_message_value; new_order_single_message_at = new_order_single_message_at + 1
  :: else -> break
  od;
  new_order_single_message_at = 0;
  do
  :: new_order_single_message_at < 12 -> new_order_single_message_record.symbol[new_order_single_message_at] = new_order_single_message_value; new_order_single_message_at = new_order_single_message_at + 1
  :: else -> break
  od;
  new_order_single_message_at = 0;
  do
  :: new_order_single_message_at < 20 -> new_order_single_message_record.broker_ref[new_order_single_message_at] = new_order_single_message_value; new_order_single_message_at = new_order_single_message_at + 1
  :: else -> break
  od;
  new_order_single_message_record.compliance_id = new_order_single_message_value;
  skip
}

/* each byte of New Order Single Message set to where it lies, so a field read out of place says so */
inline ramp_new_order_single_message(new_order_single_message_record, new_order_single_message_base) {
  new_order_single_message_at = 0;
  do
  :: new_order_single_message_at < 8 -> new_order_single_message_record.sending_time[new_order_single_message_at] = (new_order_single_message_base + 0 + new_order_single_message_at + 1) % 256; new_order_single_message_at = new_order_single_message_at + 1
  :: else -> break
  od;
  new_order_single_message_at = 0;
  do
  :: new_order_single_message_at < 8 -> new_order_single_message_record.cl_ord_id[new_order_single_message_at] = (new_order_single_message_base + 8 + new_order_single_message_at + 1) % 256; new_order_single_message_at = new_order_single_message_at + 1
  :: else -> break
  od;
  new_order_single_message_at = 0;
  do
  :: new_order_single_message_at < 8 -> new_order_single_message_record.effective_time[new_order_single_message_at] = (new_order_single_message_base + 16 + new_order_single_message_at + 1) % 256; new_order_single_message_at = new_order_single_message_at + 1
  :: else -> break
  od;
  new_order_single_message_at = 0;
  do
  :: new_order_single_message_at < 8 -> new_order_single_message_record.price[new_order_single_message_at] = (new_order_single_message_base + 24 + new_order_single_message_at + 1) % 256; new_order_single_message_at = new_order_single_message_at + 1
  :: else -> break
  od;
  new_order_single_message_at = 0;
  do
  :: new_order_single_message_at < 8 -> new_order_single_message_record.order_qty[new_order_single_message_at] = (new_order_single_message_base + 32 + new_order_single_message_at + 1) % 256; new_order_single_message_at = new_order_single_message_at + 1
  :: else -> break
  od;
  new_order_single_message_at = 0;
  do
  :: new_order_single_message_at < 8 -> new_order_single_message_record.max_floor[new_order_single_message_at] = (new_order_single_message_base + 40 + new_order_single_message_at + 1) % 256; new_order_single_message_at = new_order_single_message_at + 1
  :: else -> break
  od;
  new_order_single_message_at = 0;
  do
  :: new_order_single_message_at < 8 -> new_order_single_message_record.cash_order_qty[new_order_single_message_at] = (new_order_single_message_base + 48 + new_order_single_message_at + 1) % 256; new_order_single_message_at = new_order_single_message_at + 1
  :: else -> break
  od;
  new_order_single_message_record.side = (new_order_single_message_base + 56 + 1) % 256;
  new_order_single_message_record.ord_type = (new_order_single_message_base + 57 + 1) % 256;
  new_order_single_message_record.max_price_levels = (new_order_single_message_base + 58 + 1) % 256;
  new_order_single_message_record.time_in_force_optional = (new_order_single_message_base + 59 + 1) % 256;
  new_order_single_message_record.order_restriction_optional = (new_order_single_message_base + 60 + 1) % 256;
  new_order_single_message_record.trade_thru_time = (new_order_single_message_base + 61 + 1) % 256;
  new_order_single_message_record.liquidity_type = (new_order_single_message_base + 62 + 1) % 256;
  new_order_single_message_at = 0;
  do
  :: new_order_single_message_at < 12 -> new_order_single_message_record.account[new_order_single_message_at] = (new_order_single_message_base + 63 + new_order_single_message_at + 1) % 256; new_order_single_message_at = new_order_single_message_at + 1
  :: else -> break
  od;
  new_order_single_message_at = 0;
  do
  :: new_order_single_message_at < 12 -> new_order_single_message_record.secondary_cl_ord_id[new_order_single_message_at] = (new_order_single_message_base + 75 + new_order_single_message_at + 1) % 256; new_order_single_message_at = new_order_single_message_at + 1
  :: else -> break
  od;
  new_order_single_message_at = 0;
  do
  :: new_order_single_message_at < 12 -> new_order_single_message_record.client_code[new_order_single_message_at] = (new_order_single_message_base + 87 + new_order_single_message_at + 1) % 256; new_order_single_message_at = new_order_single_message_at + 1
  :: else -> break
  od;
  new_order_single_message_at = 0;
  do
  :: new_order_single_message_at < 4 -> new_order_single_message_record.board[new_order_single_message_at] = (new_order_single_message_base + 99 + new_order_single_message_at + 1) % 256; new_order_single_message_at = new_order_single_message_at + 1
  :: else -> break
  od;
  new_order_single_message_at = 0;
  do
  :: new_order_single_message_at < 12 -> new_order_single_message_record.symbol[new_order_single_message_at] = (new_order_single_message_base + 103 + new_order_single_message_at + 1) % 256; new_order_single_message_at = new_order_single_message_at + 1
  :: else -> break
  od;
  new_order_single_message_at = 0;
  do
  :: new_order_single_message_at < 20 -> new_order_single_message_record.broker_ref[new_order_single_message_at] = (new_order_single_message_base + 115 + new_order_single_message_at + 1) % 256; new_order_single_message_at = new_order_single_message_at + 1
  :: else -> break
  od;
  new_order_single_message_record.compliance_id = (new_order_single_message_base + 135 + 1) % 256;
  skip
}

/* New Order Single Message to the wire, 136 bytes from where the cursor stands */
inline encode_new_order_single_message(new_order_single_message_record) {
  new_order_single_message_at = 0;
  do
  :: new_order_single_message_at < 8 -> wire[at] = new_order_single_message_record.sending_time[new_order_single_message_at]; at = at + 1; new_order_single_message_at = new_order_single_message_at + 1
  :: else -> break
  od;
  new_order_single_message_at = 0;
  do
  :: new_order_single_message_at < 8 -> wire[at] = new_order_single_message_record.cl_ord_id[new_order_single_message_at]; at = at + 1; new_order_single_message_at = new_order_single_message_at + 1
  :: else -> break
  od;
  new_order_single_message_at = 0;
  do
  :: new_order_single_message_at < 8 -> wire[at] = new_order_single_message_record.effective_time[new_order_single_message_at]; at = at + 1; new_order_single_message_at = new_order_single_message_at + 1
  :: else -> break
  od;
  new_order_single_message_at = 0;
  do
  :: new_order_single_message_at < 8 -> wire[at] = new_order_single_message_record.price[new_order_single_message_at]; at = at + 1; new_order_single_message_at = new_order_single_message_at + 1
  :: else -> break
  od;
  new_order_single_message_at = 0;
  do
  :: new_order_single_message_at < 8 -> wire[at] = new_order_single_message_record.order_qty[new_order_single_message_at]; at = at + 1; new_order_single_message_at = new_order_single_message_at + 1
  :: else -> break
  od;
  new_order_single_message_at = 0;
  do
  :: new_order_single_message_at < 8 -> wire[at] = new_order_single_message_record.max_floor[new_order_single_message_at]; at = at + 1; new_order_single_message_at = new_order_single_message_at + 1
  :: else -> break
  od;
  new_order_single_message_at = 0;
  do
  :: new_order_single_message_at < 8 -> wire[at] = new_order_single_message_record.cash_order_qty[new_order_single_message_at]; at = at + 1; new_order_single_message_at = new_order_single_message_at + 1
  :: else -> break
  od;
  wire[at] = new_order_single_message_record.side; at = at + 1;
  wire[at] = new_order_single_message_record.ord_type; at = at + 1;
  wire[at] = new_order_single_message_record.max_price_levels; at = at + 1;
  wire[at] = new_order_single_message_record.time_in_force_optional; at = at + 1;
  wire[at] = new_order_single_message_record.order_restriction_optional; at = at + 1;
  wire[at] = new_order_single_message_record.trade_thru_time; at = at + 1;
  wire[at] = new_order_single_message_record.liquidity_type; at = at + 1;
  new_order_single_message_at = 0;
  do
  :: new_order_single_message_at < 12 -> wire[at] = new_order_single_message_record.account[new_order_single_message_at]; at = at + 1; new_order_single_message_at = new_order_single_message_at + 1
  :: else -> break
  od;
  new_order_single_message_at = 0;
  do
  :: new_order_single_message_at < 12 -> wire[at] = new_order_single_message_record.secondary_cl_ord_id[new_order_single_message_at]; at = at + 1; new_order_single_message_at = new_order_single_message_at + 1
  :: else -> break
  od;
  new_order_single_message_at = 0;
  do
  :: new_order_single_message_at < 12 -> wire[at] = new_order_single_message_record.client_code[new_order_single_message_at]; at = at + 1; new_order_single_message_at = new_order_single_message_at + 1
  :: else -> break
  od;
  new_order_single_message_at = 0;
  do
  :: new_order_single_message_at < 4 -> wire[at] = new_order_single_message_record.board[new_order_single_message_at]; at = at + 1; new_order_single_message_at = new_order_single_message_at + 1
  :: else -> break
  od;
  new_order_single_message_at = 0;
  do
  :: new_order_single_message_at < 12 -> wire[at] = new_order_single_message_record.symbol[new_order_single_message_at]; at = at + 1; new_order_single_message_at = new_order_single_message_at + 1
  :: else -> break
  od;
  new_order_single_message_at = 0;
  do
  :: new_order_single_message_at < 20 -> wire[at] = new_order_single_message_record.broker_ref[new_order_single_message_at]; at = at + 1; new_order_single_message_at = new_order_single_message_at + 1
  :: else -> break
  od;
  wire[at] = new_order_single_message_record.compliance_id; at = at + 1;
  skip
}

/* New Order Single Message off the wire, 136 bytes from where the cursor stands */
inline decode_new_order_single_message(new_order_single_message_record) {
  new_order_single_message_at = 0;
  do
  :: new_order_single_message_at < 8 -> new_order_single_message_record.sending_time[new_order_single_message_at] = wire[at]; at = at + 1; new_order_single_message_at = new_order_single_message_at + 1
  :: else -> break
  od;
  new_order_single_message_at = 0;
  do
  :: new_order_single_message_at < 8 -> new_order_single_message_record.cl_ord_id[new_order_single_message_at] = wire[at]; at = at + 1; new_order_single_message_at = new_order_single_message_at + 1
  :: else -> break
  od;
  new_order_single_message_at = 0;
  do
  :: new_order_single_message_at < 8 -> new_order_single_message_record.effective_time[new_order_single_message_at] = wire[at]; at = at + 1; new_order_single_message_at = new_order_single_message_at + 1
  :: else -> break
  od;
  new_order_single_message_at = 0;
  do
  :: new_order_single_message_at < 8 -> new_order_single_message_record.price[new_order_single_message_at] = wire[at]; at = at + 1; new_order_single_message_at = new_order_single_message_at + 1
  :: else -> break
  od;
  new_order_single_message_at = 0;
  do
  :: new_order_single_message_at < 8 -> new_order_single_message_record.order_qty[new_order_single_message_at] = wire[at]; at = at + 1; new_order_single_message_at = new_order_single_message_at + 1
  :: else -> break
  od;
  new_order_single_message_at = 0;
  do
  :: new_order_single_message_at < 8 -> new_order_single_message_record.max_floor[new_order_single_message_at] = wire[at]; at = at + 1; new_order_single_message_at = new_order_single_message_at + 1
  :: else -> break
  od;
  new_order_single_message_at = 0;
  do
  :: new_order_single_message_at < 8 -> new_order_single_message_record.cash_order_qty[new_order_single_message_at] = wire[at]; at = at + 1; new_order_single_message_at = new_order_single_message_at + 1
  :: else -> break
  od;
  new_order_single_message_record.side = wire[at]; at = at + 1;
  new_order_single_message_record.ord_type = wire[at]; at = at + 1;
  new_order_single_message_record.max_price_levels = wire[at]; at = at + 1;
  new_order_single_message_record.time_in_force_optional = wire[at]; at = at + 1;
  new_order_single_message_record.order_restriction_optional = wire[at]; at = at + 1;
  new_order_single_message_record.trade_thru_time = wire[at]; at = at + 1;
  new_order_single_message_record.liquidity_type = wire[at]; at = at + 1;
  new_order_single_message_at = 0;
  do
  :: new_order_single_message_at < 12 -> new_order_single_message_record.account[new_order_single_message_at] = wire[at]; at = at + 1; new_order_single_message_at = new_order_single_message_at + 1
  :: else -> break
  od;
  new_order_single_message_at = 0;
  do
  :: new_order_single_message_at < 12 -> new_order_single_message_record.secondary_cl_ord_id[new_order_single_message_at] = wire[at]; at = at + 1; new_order_single_message_at = new_order_single_message_at + 1
  :: else -> break
  od;
  new_order_single_message_at = 0;
  do
  :: new_order_single_message_at < 12 -> new_order_single_message_record.client_code[new_order_single_message_at] = wire[at]; at = at + 1; new_order_single_message_at = new_order_single_message_at + 1
  :: else -> break
  od;
  new_order_single_message_at = 0;
  do
  :: new_order_single_message_at < 4 -> new_order_single_message_record.board[new_order_single_message_at] = wire[at]; at = at + 1; new_order_single_message_at = new_order_single_message_at + 1
  :: else -> break
  od;
  new_order_single_message_at = 0;
  do
  :: new_order_single_message_at < 12 -> new_order_single_message_record.symbol[new_order_single_message_at] = wire[at]; at = at + 1; new_order_single_message_at = new_order_single_message_at + 1
  :: else -> break
  od;
  new_order_single_message_at = 0;
  do
  :: new_order_single_message_at < 20 -> new_order_single_message_record.broker_ref[new_order_single_message_at] = wire[at]; at = at + 1; new_order_single_message_at = new_order_single_message_at + 1
  :: else -> break
  od;
  new_order_single_message_record.compliance_id = wire[at]; at = at + 1;
  skip
}

/* what was read of New Order Single Message is what was written, byte for byte */
inline equal_new_order_single_message(new_order_single_message_read, new_order_single_message_written) {
  new_order_single_message_at = 0;
  do
  :: new_order_single_message_at < 8 -> assert(new_order_single_message_read.sending_time[new_order_single_message_at] == new_order_single_message_written.sending_time[new_order_single_message_at]); new_order_single_message_at = new_order_single_message_at + 1
  :: else -> break
  od;
  new_order_single_message_at = 0;
  do
  :: new_order_single_message_at < 8 -> assert(new_order_single_message_read.cl_ord_id[new_order_single_message_at] == new_order_single_message_written.cl_ord_id[new_order_single_message_at]); new_order_single_message_at = new_order_single_message_at + 1
  :: else -> break
  od;
  new_order_single_message_at = 0;
  do
  :: new_order_single_message_at < 8 -> assert(new_order_single_message_read.effective_time[new_order_single_message_at] == new_order_single_message_written.effective_time[new_order_single_message_at]); new_order_single_message_at = new_order_single_message_at + 1
  :: else -> break
  od;
  new_order_single_message_at = 0;
  do
  :: new_order_single_message_at < 8 -> assert(new_order_single_message_read.price[new_order_single_message_at] == new_order_single_message_written.price[new_order_single_message_at]); new_order_single_message_at = new_order_single_message_at + 1
  :: else -> break
  od;
  new_order_single_message_at = 0;
  do
  :: new_order_single_message_at < 8 -> assert(new_order_single_message_read.order_qty[new_order_single_message_at] == new_order_single_message_written.order_qty[new_order_single_message_at]); new_order_single_message_at = new_order_single_message_at + 1
  :: else -> break
  od;
  new_order_single_message_at = 0;
  do
  :: new_order_single_message_at < 8 -> assert(new_order_single_message_read.max_floor[new_order_single_message_at] == new_order_single_message_written.max_floor[new_order_single_message_at]); new_order_single_message_at = new_order_single_message_at + 1
  :: else -> break
  od;
  new_order_single_message_at = 0;
  do
  :: new_order_single_message_at < 8 -> assert(new_order_single_message_read.cash_order_qty[new_order_single_message_at] == new_order_single_message_written.cash_order_qty[new_order_single_message_at]); new_order_single_message_at = new_order_single_message_at + 1
  :: else -> break
  od;
  assert(new_order_single_message_read.side == new_order_single_message_written.side);
  assert(new_order_single_message_read.ord_type == new_order_single_message_written.ord_type);
  assert(new_order_single_message_read.max_price_levels == new_order_single_message_written.max_price_levels);
  assert(new_order_single_message_read.time_in_force_optional == new_order_single_message_written.time_in_force_optional);
  assert(new_order_single_message_read.order_restriction_optional == new_order_single_message_written.order_restriction_optional);
  assert(new_order_single_message_read.trade_thru_time == new_order_single_message_written.trade_thru_time);
  assert(new_order_single_message_read.liquidity_type == new_order_single_message_written.liquidity_type);
  new_order_single_message_at = 0;
  do
  :: new_order_single_message_at < 12 -> assert(new_order_single_message_read.account[new_order_single_message_at] == new_order_single_message_written.account[new_order_single_message_at]); new_order_single_message_at = new_order_single_message_at + 1
  :: else -> break
  od;
  new_order_single_message_at = 0;
  do
  :: new_order_single_message_at < 12 -> assert(new_order_single_message_read.secondary_cl_ord_id[new_order_single_message_at] == new_order_single_message_written.secondary_cl_ord_id[new_order_single_message_at]); new_order_single_message_at = new_order_single_message_at + 1
  :: else -> break
  od;
  new_order_single_message_at = 0;
  do
  :: new_order_single_message_at < 12 -> assert(new_order_single_message_read.client_code[new_order_single_message_at] == new_order_single_message_written.client_code[new_order_single_message_at]); new_order_single_message_at = new_order_single_message_at + 1
  :: else -> break
  od;
  new_order_single_message_at = 0;
  do
  :: new_order_single_message_at < 4 -> assert(new_order_single_message_read.board[new_order_single_message_at] == new_order_single_message_written.board[new_order_single_message_at]); new_order_single_message_at = new_order_single_message_at + 1
  :: else -> break
  od;
  new_order_single_message_at = 0;
  do
  :: new_order_single_message_at < 12 -> assert(new_order_single_message_read.symbol[new_order_single_message_at] == new_order_single_message_written.symbol[new_order_single_message_at]); new_order_single_message_at = new_order_single_message_at + 1
  :: else -> break
  od;
  new_order_single_message_at = 0;
  do
  :: new_order_single_message_at < 20 -> assert(new_order_single_message_read.broker_ref[new_order_single_message_at] == new_order_single_message_written.broker_ref[new_order_single_message_at]); new_order_single_message_at = new_order_single_message_at + 1
  :: else -> break
  od;
  assert(new_order_single_message_read.compliance_id == new_order_single_message_written.compliance_id);
  skip
}

/* ---- Order Cancel Request Message: 32 bytes ---------------------------------- */

/* OrderCancelRequestMessage */
typedef OrderCancelRequestMessage {
  byte sending_time[8];
  byte cl_ord_id[8];
  byte orig_cl_ord_id[8];
  byte order_id[8]
};

int order_cancel_request_message_at;

/* every byte of Order Cancel Request Message set to one value */
inline fill_order_cancel_request_message(order_cancel_request_message_record, order_cancel_request_message_value) {
  order_cancel_request_message_at = 0;
  do
  :: order_cancel_request_message_at < 8 -> order_cancel_request_message_record.sending_time[order_cancel_request_message_at] = order_cancel_request_message_value; order_cancel_request_message_at = order_cancel_request_message_at + 1
  :: else -> break
  od;
  order_cancel_request_message_at = 0;
  do
  :: order_cancel_request_message_at < 8 -> order_cancel_request_message_record.cl_ord_id[order_cancel_request_message_at] = order_cancel_request_message_value; order_cancel_request_message_at = order_cancel_request_message_at + 1
  :: else -> break
  od;
  order_cancel_request_message_at = 0;
  do
  :: order_cancel_request_message_at < 8 -> order_cancel_request_message_record.orig_cl_ord_id[order_cancel_request_message_at] = order_cancel_request_message_value; order_cancel_request_message_at = order_cancel_request_message_at + 1
  :: else -> break
  od;
  order_cancel_request_message_at = 0;
  do
  :: order_cancel_request_message_at < 8 -> order_cancel_request_message_record.order_id[order_cancel_request_message_at] = order_cancel_request_message_value; order_cancel_request_message_at = order_cancel_request_message_at + 1
  :: else -> break
  od;
  skip
}

/* each byte of Order Cancel Request Message set to where it lies, so a field read out of place says so */
inline ramp_order_cancel_request_message(order_cancel_request_message_record, order_cancel_request_message_base) {
  order_cancel_request_message_at = 0;
  do
  :: order_cancel_request_message_at < 8 -> order_cancel_request_message_record.sending_time[order_cancel_request_message_at] = (order_cancel_request_message_base + 0 + order_cancel_request_message_at + 1) % 256; order_cancel_request_message_at = order_cancel_request_message_at + 1
  :: else -> break
  od;
  order_cancel_request_message_at = 0;
  do
  :: order_cancel_request_message_at < 8 -> order_cancel_request_message_record.cl_ord_id[order_cancel_request_message_at] = (order_cancel_request_message_base + 8 + order_cancel_request_message_at + 1) % 256; order_cancel_request_message_at = order_cancel_request_message_at + 1
  :: else -> break
  od;
  order_cancel_request_message_at = 0;
  do
  :: order_cancel_request_message_at < 8 -> order_cancel_request_message_record.orig_cl_ord_id[order_cancel_request_message_at] = (order_cancel_request_message_base + 16 + order_cancel_request_message_at + 1) % 256; order_cancel_request_message_at = order_cancel_request_message_at + 1
  :: else -> break
  od;
  order_cancel_request_message_at = 0;
  do
  :: order_cancel_request_message_at < 8 -> order_cancel_request_message_record.order_id[order_cancel_request_message_at] = (order_cancel_request_message_base + 24 + order_cancel_request_message_at + 1) % 256; order_cancel_request_message_at = order_cancel_request_message_at + 1
  :: else -> break
  od;
  skip
}

/* Order Cancel Request Message to the wire, 32 bytes from where the cursor stands */
inline encode_order_cancel_request_message(order_cancel_request_message_record) {
  order_cancel_request_message_at = 0;
  do
  :: order_cancel_request_message_at < 8 -> wire[at] = order_cancel_request_message_record.sending_time[order_cancel_request_message_at]; at = at + 1; order_cancel_request_message_at = order_cancel_request_message_at + 1
  :: else -> break
  od;
  order_cancel_request_message_at = 0;
  do
  :: order_cancel_request_message_at < 8 -> wire[at] = order_cancel_request_message_record.cl_ord_id[order_cancel_request_message_at]; at = at + 1; order_cancel_request_message_at = order_cancel_request_message_at + 1
  :: else -> break
  od;
  order_cancel_request_message_at = 0;
  do
  :: order_cancel_request_message_at < 8 -> wire[at] = order_cancel_request_message_record.orig_cl_ord_id[order_cancel_request_message_at]; at = at + 1; order_cancel_request_message_at = order_cancel_request_message_at + 1
  :: else -> break
  od;
  order_cancel_request_message_at = 0;
  do
  :: order_cancel_request_message_at < 8 -> wire[at] = order_cancel_request_message_record.order_id[order_cancel_request_message_at]; at = at + 1; order_cancel_request_message_at = order_cancel_request_message_at + 1
  :: else -> break
  od;
  skip
}

/* Order Cancel Request Message off the wire, 32 bytes from where the cursor stands */
inline decode_order_cancel_request_message(order_cancel_request_message_record) {
  order_cancel_request_message_at = 0;
  do
  :: order_cancel_request_message_at < 8 -> order_cancel_request_message_record.sending_time[order_cancel_request_message_at] = wire[at]; at = at + 1; order_cancel_request_message_at = order_cancel_request_message_at + 1
  :: else -> break
  od;
  order_cancel_request_message_at = 0;
  do
  :: order_cancel_request_message_at < 8 -> order_cancel_request_message_record.cl_ord_id[order_cancel_request_message_at] = wire[at]; at = at + 1; order_cancel_request_message_at = order_cancel_request_message_at + 1
  :: else -> break
  od;
  order_cancel_request_message_at = 0;
  do
  :: order_cancel_request_message_at < 8 -> order_cancel_request_message_record.orig_cl_ord_id[order_cancel_request_message_at] = wire[at]; at = at + 1; order_cancel_request_message_at = order_cancel_request_message_at + 1
  :: else -> break
  od;
  order_cancel_request_message_at = 0;
  do
  :: order_cancel_request_message_at < 8 -> order_cancel_request_message_record.order_id[order_cancel_request_message_at] = wire[at]; at = at + 1; order_cancel_request_message_at = order_cancel_request_message_at + 1
  :: else -> break
  od;
  skip
}

/* what was read of Order Cancel Request Message is what was written, byte for byte */
inline equal_order_cancel_request_message(order_cancel_request_message_read, order_cancel_request_message_written) {
  order_cancel_request_message_at = 0;
  do
  :: order_cancel_request_message_at < 8 -> assert(order_cancel_request_message_read.sending_time[order_cancel_request_message_at] == order_cancel_request_message_written.sending_time[order_cancel_request_message_at]); order_cancel_request_message_at = order_cancel_request_message_at + 1
  :: else -> break
  od;
  order_cancel_request_message_at = 0;
  do
  :: order_cancel_request_message_at < 8 -> assert(order_cancel_request_message_read.cl_ord_id[order_cancel_request_message_at] == order_cancel_request_message_written.cl_ord_id[order_cancel_request_message_at]); order_cancel_request_message_at = order_cancel_request_message_at + 1
  :: else -> break
  od;
  order_cancel_request_message_at = 0;
  do
  :: order_cancel_request_message_at < 8 -> assert(order_cancel_request_message_read.orig_cl_ord_id[order_cancel_request_message_at] == order_cancel_request_message_written.orig_cl_ord_id[order_cancel_request_message_at]); order_cancel_request_message_at = order_cancel_request_message_at + 1
  :: else -> break
  od;
  order_cancel_request_message_at = 0;
  do
  :: order_cancel_request_message_at < 8 -> assert(order_cancel_request_message_read.order_id[order_cancel_request_message_at] == order_cancel_request_message_written.order_id[order_cancel_request_message_at]); order_cancel_request_message_at = order_cancel_request_message_at + 1
  :: else -> break
  od;
  skip
}

/* ---- Order Mass Cancel Request Message: 69 bytes ----------------------------- */

/* OrderMassCancelRequestMessage */
typedef OrderMassCancelRequestMessage {
  byte sending_time[8];
  byte cl_ord_id[8];
  byte side_optional;
  byte account[12];
  byte secondary_cl_ord_id[12];
  byte client_code[12];
  byte board[4];
  byte symbol[12]
};

int order_mass_cancel_request_message_at;

/* every byte of Order Mass Cancel Request Message set to one value */
inline fill_order_mass_cancel_request_message(order_mass_cancel_request_message_record, order_mass_cancel_request_message_value) {
  order_mass_cancel_request_message_at = 0;
  do
  :: order_mass_cancel_request_message_at < 8 -> order_mass_cancel_request_message_record.sending_time[order_mass_cancel_request_message_at] = order_mass_cancel_request_message_value; order_mass_cancel_request_message_at = order_mass_cancel_request_message_at + 1
  :: else -> break
  od;
  order_mass_cancel_request_message_at = 0;
  do
  :: order_mass_cancel_request_message_at < 8 -> order_mass_cancel_request_message_record.cl_ord_id[order_mass_cancel_request_message_at] = order_mass_cancel_request_message_value; order_mass_cancel_request_message_at = order_mass_cancel_request_message_at + 1
  :: else -> break
  od;
  order_mass_cancel_request_message_record.side_optional = order_mass_cancel_request_message_value;
  order_mass_cancel_request_message_at = 0;
  do
  :: order_mass_cancel_request_message_at < 12 -> order_mass_cancel_request_message_record.account[order_mass_cancel_request_message_at] = order_mass_cancel_request_message_value; order_mass_cancel_request_message_at = order_mass_cancel_request_message_at + 1
  :: else -> break
  od;
  order_mass_cancel_request_message_at = 0;
  do
  :: order_mass_cancel_request_message_at < 12 -> order_mass_cancel_request_message_record.secondary_cl_ord_id[order_mass_cancel_request_message_at] = order_mass_cancel_request_message_value; order_mass_cancel_request_message_at = order_mass_cancel_request_message_at + 1
  :: else -> break
  od;
  order_mass_cancel_request_message_at = 0;
  do
  :: order_mass_cancel_request_message_at < 12 -> order_mass_cancel_request_message_record.client_code[order_mass_cancel_request_message_at] = order_mass_cancel_request_message_value; order_mass_cancel_request_message_at = order_mass_cancel_request_message_at + 1
  :: else -> break
  od;
  order_mass_cancel_request_message_at = 0;
  do
  :: order_mass_cancel_request_message_at < 4 -> order_mass_cancel_request_message_record.board[order_mass_cancel_request_message_at] = order_mass_cancel_request_message_value; order_mass_cancel_request_message_at = order_mass_cancel_request_message_at + 1
  :: else -> break
  od;
  order_mass_cancel_request_message_at = 0;
  do
  :: order_mass_cancel_request_message_at < 12 -> order_mass_cancel_request_message_record.symbol[order_mass_cancel_request_message_at] = order_mass_cancel_request_message_value; order_mass_cancel_request_message_at = order_mass_cancel_request_message_at + 1
  :: else -> break
  od;
  skip
}

/* each byte of Order Mass Cancel Request Message set to where it lies, so a field read out of place says so */
inline ramp_order_mass_cancel_request_message(order_mass_cancel_request_message_record, order_mass_cancel_request_message_base) {
  order_mass_cancel_request_message_at = 0;
  do
  :: order_mass_cancel_request_message_at < 8 -> order_mass_cancel_request_message_record.sending_time[order_mass_cancel_request_message_at] = (order_mass_cancel_request_message_base + 0 + order_mass_cancel_request_message_at + 1) % 256; order_mass_cancel_request_message_at = order_mass_cancel_request_message_at + 1
  :: else -> break
  od;
  order_mass_cancel_request_message_at = 0;
  do
  :: order_mass_cancel_request_message_at < 8 -> order_mass_cancel_request_message_record.cl_ord_id[order_mass_cancel_request_message_at] = (order_mass_cancel_request_message_base + 8 + order_mass_cancel_request_message_at + 1) % 256; order_mass_cancel_request_message_at = order_mass_cancel_request_message_at + 1
  :: else -> break
  od;
  order_mass_cancel_request_message_record.side_optional = (order_mass_cancel_request_message_base + 16 + 1) % 256;
  order_mass_cancel_request_message_at = 0;
  do
  :: order_mass_cancel_request_message_at < 12 -> order_mass_cancel_request_message_record.account[order_mass_cancel_request_message_at] = (order_mass_cancel_request_message_base + 17 + order_mass_cancel_request_message_at + 1) % 256; order_mass_cancel_request_message_at = order_mass_cancel_request_message_at + 1
  :: else -> break
  od;
  order_mass_cancel_request_message_at = 0;
  do
  :: order_mass_cancel_request_message_at < 12 -> order_mass_cancel_request_message_record.secondary_cl_ord_id[order_mass_cancel_request_message_at] = (order_mass_cancel_request_message_base + 29 + order_mass_cancel_request_message_at + 1) % 256; order_mass_cancel_request_message_at = order_mass_cancel_request_message_at + 1
  :: else -> break
  od;
  order_mass_cancel_request_message_at = 0;
  do
  :: order_mass_cancel_request_message_at < 12 -> order_mass_cancel_request_message_record.client_code[order_mass_cancel_request_message_at] = (order_mass_cancel_request_message_base + 41 + order_mass_cancel_request_message_at + 1) % 256; order_mass_cancel_request_message_at = order_mass_cancel_request_message_at + 1
  :: else -> break
  od;
  order_mass_cancel_request_message_at = 0;
  do
  :: order_mass_cancel_request_message_at < 4 -> order_mass_cancel_request_message_record.board[order_mass_cancel_request_message_at] = (order_mass_cancel_request_message_base + 53 + order_mass_cancel_request_message_at + 1) % 256; order_mass_cancel_request_message_at = order_mass_cancel_request_message_at + 1
  :: else -> break
  od;
  order_mass_cancel_request_message_at = 0;
  do
  :: order_mass_cancel_request_message_at < 12 -> order_mass_cancel_request_message_record.symbol[order_mass_cancel_request_message_at] = (order_mass_cancel_request_message_base + 57 + order_mass_cancel_request_message_at + 1) % 256; order_mass_cancel_request_message_at = order_mass_cancel_request_message_at + 1
  :: else -> break
  od;
  skip
}

/* Order Mass Cancel Request Message to the wire, 69 bytes from where the cursor stands */
inline encode_order_mass_cancel_request_message(order_mass_cancel_request_message_record) {
  order_mass_cancel_request_message_at = 0;
  do
  :: order_mass_cancel_request_message_at < 8 -> wire[at] = order_mass_cancel_request_message_record.sending_time[order_mass_cancel_request_message_at]; at = at + 1; order_mass_cancel_request_message_at = order_mass_cancel_request_message_at + 1
  :: else -> break
  od;
  order_mass_cancel_request_message_at = 0;
  do
  :: order_mass_cancel_request_message_at < 8 -> wire[at] = order_mass_cancel_request_message_record.cl_ord_id[order_mass_cancel_request_message_at]; at = at + 1; order_mass_cancel_request_message_at = order_mass_cancel_request_message_at + 1
  :: else -> break
  od;
  wire[at] = order_mass_cancel_request_message_record.side_optional; at = at + 1;
  order_mass_cancel_request_message_at = 0;
  do
  :: order_mass_cancel_request_message_at < 12 -> wire[at] = order_mass_cancel_request_message_record.account[order_mass_cancel_request_message_at]; at = at + 1; order_mass_cancel_request_message_at = order_mass_cancel_request_message_at + 1
  :: else -> break
  od;
  order_mass_cancel_request_message_at = 0;
  do
  :: order_mass_cancel_request_message_at < 12 -> wire[at] = order_mass_cancel_request_message_record.secondary_cl_ord_id[order_mass_cancel_request_message_at]; at = at + 1; order_mass_cancel_request_message_at = order_mass_cancel_request_message_at + 1
  :: else -> break
  od;
  order_mass_cancel_request_message_at = 0;
  do
  :: order_mass_cancel_request_message_at < 12 -> wire[at] = order_mass_cancel_request_message_record.client_code[order_mass_cancel_request_message_at]; at = at + 1; order_mass_cancel_request_message_at = order_mass_cancel_request_message_at + 1
  :: else -> break
  od;
  order_mass_cancel_request_message_at = 0;
  do
  :: order_mass_cancel_request_message_at < 4 -> wire[at] = order_mass_cancel_request_message_record.board[order_mass_cancel_request_message_at]; at = at + 1; order_mass_cancel_request_message_at = order_mass_cancel_request_message_at + 1
  :: else -> break
  od;
  order_mass_cancel_request_message_at = 0;
  do
  :: order_mass_cancel_request_message_at < 12 -> wire[at] = order_mass_cancel_request_message_record.symbol[order_mass_cancel_request_message_at]; at = at + 1; order_mass_cancel_request_message_at = order_mass_cancel_request_message_at + 1
  :: else -> break
  od;
  skip
}

/* Order Mass Cancel Request Message off the wire, 69 bytes from where the cursor stands */
inline decode_order_mass_cancel_request_message(order_mass_cancel_request_message_record) {
  order_mass_cancel_request_message_at = 0;
  do
  :: order_mass_cancel_request_message_at < 8 -> order_mass_cancel_request_message_record.sending_time[order_mass_cancel_request_message_at] = wire[at]; at = at + 1; order_mass_cancel_request_message_at = order_mass_cancel_request_message_at + 1
  :: else -> break
  od;
  order_mass_cancel_request_message_at = 0;
  do
  :: order_mass_cancel_request_message_at < 8 -> order_mass_cancel_request_message_record.cl_ord_id[order_mass_cancel_request_message_at] = wire[at]; at = at + 1; order_mass_cancel_request_message_at = order_mass_cancel_request_message_at + 1
  :: else -> break
  od;
  order_mass_cancel_request_message_record.side_optional = wire[at]; at = at + 1;
  order_mass_cancel_request_message_at = 0;
  do
  :: order_mass_cancel_request_message_at < 12 -> order_mass_cancel_request_message_record.account[order_mass_cancel_request_message_at] = wire[at]; at = at + 1; order_mass_cancel_request_message_at = order_mass_cancel_request_message_at + 1
  :: else -> break
  od;
  order_mass_cancel_request_message_at = 0;
  do
  :: order_mass_cancel_request_message_at < 12 -> order_mass_cancel_request_message_record.secondary_cl_ord_id[order_mass_cancel_request_message_at] = wire[at]; at = at + 1; order_mass_cancel_request_message_at = order_mass_cancel_request_message_at + 1
  :: else -> break
  od;
  order_mass_cancel_request_message_at = 0;
  do
  :: order_mass_cancel_request_message_at < 12 -> order_mass_cancel_request_message_record.client_code[order_mass_cancel_request_message_at] = wire[at]; at = at + 1; order_mass_cancel_request_message_at = order_mass_cancel_request_message_at + 1
  :: else -> break
  od;
  order_mass_cancel_request_message_at = 0;
  do
  :: order_mass_cancel_request_message_at < 4 -> order_mass_cancel_request_message_record.board[order_mass_cancel_request_message_at] = wire[at]; at = at + 1; order_mass_cancel_request_message_at = order_mass_cancel_request_message_at + 1
  :: else -> break
  od;
  order_mass_cancel_request_message_at = 0;
  do
  :: order_mass_cancel_request_message_at < 12 -> order_mass_cancel_request_message_record.symbol[order_mass_cancel_request_message_at] = wire[at]; at = at + 1; order_mass_cancel_request_message_at = order_mass_cancel_request_message_at + 1
  :: else -> break
  od;
  skip
}

/* what was read of Order Mass Cancel Request Message is what was written, byte for byte */
inline equal_order_mass_cancel_request_message(order_mass_cancel_request_message_read, order_mass_cancel_request_message_written) {
  order_mass_cancel_request_message_at = 0;
  do
  :: order_mass_cancel_request_message_at < 8 -> assert(order_mass_cancel_request_message_read.sending_time[order_mass_cancel_request_message_at] == order_mass_cancel_request_message_written.sending_time[order_mass_cancel_request_message_at]); order_mass_cancel_request_message_at = order_mass_cancel_request_message_at + 1
  :: else -> break
  od;
  order_mass_cancel_request_message_at = 0;
  do
  :: order_mass_cancel_request_message_at < 8 -> assert(order_mass_cancel_request_message_read.cl_ord_id[order_mass_cancel_request_message_at] == order_mass_cancel_request_message_written.cl_ord_id[order_mass_cancel_request_message_at]); order_mass_cancel_request_message_at = order_mass_cancel_request_message_at + 1
  :: else -> break
  od;
  assert(order_mass_cancel_request_message_read.side_optional == order_mass_cancel_request_message_written.side_optional);
  order_mass_cancel_request_message_at = 0;
  do
  :: order_mass_cancel_request_message_at < 12 -> assert(order_mass_cancel_request_message_read.account[order_mass_cancel_request_message_at] == order_mass_cancel_request_message_written.account[order_mass_cancel_request_message_at]); order_mass_cancel_request_message_at = order_mass_cancel_request_message_at + 1
  :: else -> break
  od;
  order_mass_cancel_request_message_at = 0;
  do
  :: order_mass_cancel_request_message_at < 12 -> assert(order_mass_cancel_request_message_read.secondary_cl_ord_id[order_mass_cancel_request_message_at] == order_mass_cancel_request_message_written.secondary_cl_ord_id[order_mass_cancel_request_message_at]); order_mass_cancel_request_message_at = order_mass_cancel_request_message_at + 1
  :: else -> break
  od;
  order_mass_cancel_request_message_at = 0;
  do
  :: order_mass_cancel_request_message_at < 12 -> assert(order_mass_cancel_request_message_read.client_code[order_mass_cancel_request_message_at] == order_mass_cancel_request_message_written.client_code[order_mass_cancel_request_message_at]); order_mass_cancel_request_message_at = order_mass_cancel_request_message_at + 1
  :: else -> break
  od;
  order_mass_cancel_request_message_at = 0;
  do
  :: order_mass_cancel_request_message_at < 4 -> assert(order_mass_cancel_request_message_read.board[order_mass_cancel_request_message_at] == order_mass_cancel_request_message_written.board[order_mass_cancel_request_message_at]); order_mass_cancel_request_message_at = order_mass_cancel_request_message_at + 1
  :: else -> break
  od;
  order_mass_cancel_request_message_at = 0;
  do
  :: order_mass_cancel_request_message_at < 12 -> assert(order_mass_cancel_request_message_read.symbol[order_mass_cancel_request_message_at] == order_mass_cancel_request_message_written.symbol[order_mass_cancel_request_message_at]); order_mass_cancel_request_message_at = order_mass_cancel_request_message_at + 1
  :: else -> break
  od;
  skip
}

/* ---- Order Replace Request Message: 122 bytes -------------------------------- */

/* OrderReplaceRequestMessage */
typedef OrderReplaceRequestMessage {
  byte sending_time[8];
  byte cl_ord_id[8];
  byte order_id[8];
  byte orig_cl_ord_id[8];
  byte price[8];
  byte order_qty[8];
  byte side;
  byte account[12];
  byte secondary_cl_ord_id[12];
  byte client_code[12];
  byte board[4];
  byte symbol[12];
  byte broker_ref[20];
  byte compliance_id
};

int order_replace_request_message_at;

/* every byte of Order Replace Request Message set to one value */
inline fill_order_replace_request_message(order_replace_request_message_record, order_replace_request_message_value) {
  order_replace_request_message_at = 0;
  do
  :: order_replace_request_message_at < 8 -> order_replace_request_message_record.sending_time[order_replace_request_message_at] = order_replace_request_message_value; order_replace_request_message_at = order_replace_request_message_at + 1
  :: else -> break
  od;
  order_replace_request_message_at = 0;
  do
  :: order_replace_request_message_at < 8 -> order_replace_request_message_record.cl_ord_id[order_replace_request_message_at] = order_replace_request_message_value; order_replace_request_message_at = order_replace_request_message_at + 1
  :: else -> break
  od;
  order_replace_request_message_at = 0;
  do
  :: order_replace_request_message_at < 8 -> order_replace_request_message_record.order_id[order_replace_request_message_at] = order_replace_request_message_value; order_replace_request_message_at = order_replace_request_message_at + 1
  :: else -> break
  od;
  order_replace_request_message_at = 0;
  do
  :: order_replace_request_message_at < 8 -> order_replace_request_message_record.orig_cl_ord_id[order_replace_request_message_at] = order_replace_request_message_value; order_replace_request_message_at = order_replace_request_message_at + 1
  :: else -> break
  od;
  order_replace_request_message_at = 0;
  do
  :: order_replace_request_message_at < 8 -> order_replace_request_message_record.price[order_replace_request_message_at] = order_replace_request_message_value; order_replace_request_message_at = order_replace_request_message_at + 1
  :: else -> break
  od;
  order_replace_request_message_at = 0;
  do
  :: order_replace_request_message_at < 8 -> order_replace_request_message_record.order_qty[order_replace_request_message_at] = order_replace_request_message_value; order_replace_request_message_at = order_replace_request_message_at + 1
  :: else -> break
  od;
  order_replace_request_message_record.side = order_replace_request_message_value;
  order_replace_request_message_at = 0;
  do
  :: order_replace_request_message_at < 12 -> order_replace_request_message_record.account[order_replace_request_message_at] = order_replace_request_message_value; order_replace_request_message_at = order_replace_request_message_at + 1
  :: else -> break
  od;
  order_replace_request_message_at = 0;
  do
  :: order_replace_request_message_at < 12 -> order_replace_request_message_record.secondary_cl_ord_id[order_replace_request_message_at] = order_replace_request_message_value; order_replace_request_message_at = order_replace_request_message_at + 1
  :: else -> break
  od;
  order_replace_request_message_at = 0;
  do
  :: order_replace_request_message_at < 12 -> order_replace_request_message_record.client_code[order_replace_request_message_at] = order_replace_request_message_value; order_replace_request_message_at = order_replace_request_message_at + 1
  :: else -> break
  od;
  order_replace_request_message_at = 0;
  do
  :: order_replace_request_message_at < 4 -> order_replace_request_message_record.board[order_replace_request_message_at] = order_replace_request_message_value; order_replace_request_message_at = order_replace_request_message_at + 1
  :: else -> break
  od;
  order_replace_request_message_at = 0;
  do
  :: order_replace_request_message_at < 12 -> order_replace_request_message_record.symbol[order_replace_request_message_at] = order_replace_request_message_value; order_replace_request_message_at = order_replace_request_message_at + 1
  :: else -> break
  od;
  order_replace_request_message_at = 0;
  do
  :: order_replace_request_message_at < 20 -> order_replace_request_message_record.broker_ref[order_replace_request_message_at] = order_replace_request_message_value; order_replace_request_message_at = order_replace_request_message_at + 1
  :: else -> break
  od;
  order_replace_request_message_record.compliance_id = order_replace_request_message_value;
  skip
}

/* each byte of Order Replace Request Message set to where it lies, so a field read out of place says so */
inline ramp_order_replace_request_message(order_replace_request_message_record, order_replace_request_message_base) {
  order_replace_request_message_at = 0;
  do
  :: order_replace_request_message_at < 8 -> order_replace_request_message_record.sending_time[order_replace_request_message_at] = (order_replace_request_message_base + 0 + order_replace_request_message_at + 1) % 256; order_replace_request_message_at = order_replace_request_message_at + 1
  :: else -> break
  od;
  order_replace_request_message_at = 0;
  do
  :: order_replace_request_message_at < 8 -> order_replace_request_message_record.cl_ord_id[order_replace_request_message_at] = (order_replace_request_message_base + 8 + order_replace_request_message_at + 1) % 256; order_replace_request_message_at = order_replace_request_message_at + 1
  :: else -> break
  od;
  order_replace_request_message_at = 0;
  do
  :: order_replace_request_message_at < 8 -> order_replace_request_message_record.order_id[order_replace_request_message_at] = (order_replace_request_message_base + 16 + order_replace_request_message_at + 1) % 256; order_replace_request_message_at = order_replace_request_message_at + 1
  :: else -> break
  od;
  order_replace_request_message_at = 0;
  do
  :: order_replace_request_message_at < 8 -> order_replace_request_message_record.orig_cl_ord_id[order_replace_request_message_at] = (order_replace_request_message_base + 24 + order_replace_request_message_at + 1) % 256; order_replace_request_message_at = order_replace_request_message_at + 1
  :: else -> break
  od;
  order_replace_request_message_at = 0;
  do
  :: order_replace_request_message_at < 8 -> order_replace_request_message_record.price[order_replace_request_message_at] = (order_replace_request_message_base + 32 + order_replace_request_message_at + 1) % 256; order_replace_request_message_at = order_replace_request_message_at + 1
  :: else -> break
  od;
  order_replace_request_message_at = 0;
  do
  :: order_replace_request_message_at < 8 -> order_replace_request_message_record.order_qty[order_replace_request_message_at] = (order_replace_request_message_base + 40 + order_replace_request_message_at + 1) % 256; order_replace_request_message_at = order_replace_request_message_at + 1
  :: else -> break
  od;
  order_replace_request_message_record.side = (order_replace_request_message_base + 48 + 1) % 256;
  order_replace_request_message_at = 0;
  do
  :: order_replace_request_message_at < 12 -> order_replace_request_message_record.account[order_replace_request_message_at] = (order_replace_request_message_base + 49 + order_replace_request_message_at + 1) % 256; order_replace_request_message_at = order_replace_request_message_at + 1
  :: else -> break
  od;
  order_replace_request_message_at = 0;
  do
  :: order_replace_request_message_at < 12 -> order_replace_request_message_record.secondary_cl_ord_id[order_replace_request_message_at] = (order_replace_request_message_base + 61 + order_replace_request_message_at + 1) % 256; order_replace_request_message_at = order_replace_request_message_at + 1
  :: else -> break
  od;
  order_replace_request_message_at = 0;
  do
  :: order_replace_request_message_at < 12 -> order_replace_request_message_record.client_code[order_replace_request_message_at] = (order_replace_request_message_base + 73 + order_replace_request_message_at + 1) % 256; order_replace_request_message_at = order_replace_request_message_at + 1
  :: else -> break
  od;
  order_replace_request_message_at = 0;
  do
  :: order_replace_request_message_at < 4 -> order_replace_request_message_record.board[order_replace_request_message_at] = (order_replace_request_message_base + 85 + order_replace_request_message_at + 1) % 256; order_replace_request_message_at = order_replace_request_message_at + 1
  :: else -> break
  od;
  order_replace_request_message_at = 0;
  do
  :: order_replace_request_message_at < 12 -> order_replace_request_message_record.symbol[order_replace_request_message_at] = (order_replace_request_message_base + 89 + order_replace_request_message_at + 1) % 256; order_replace_request_message_at = order_replace_request_message_at + 1
  :: else -> break
  od;
  order_replace_request_message_at = 0;
  do
  :: order_replace_request_message_at < 20 -> order_replace_request_message_record.broker_ref[order_replace_request_message_at] = (order_replace_request_message_base + 101 + order_replace_request_message_at + 1) % 256; order_replace_request_message_at = order_replace_request_message_at + 1
  :: else -> break
  od;
  order_replace_request_message_record.compliance_id = (order_replace_request_message_base + 121 + 1) % 256;
  skip
}

/* Order Replace Request Message to the wire, 122 bytes from where the cursor stands */
inline encode_order_replace_request_message(order_replace_request_message_record) {
  order_replace_request_message_at = 0;
  do
  :: order_replace_request_message_at < 8 -> wire[at] = order_replace_request_message_record.sending_time[order_replace_request_message_at]; at = at + 1; order_replace_request_message_at = order_replace_request_message_at + 1
  :: else -> break
  od;
  order_replace_request_message_at = 0;
  do
  :: order_replace_request_message_at < 8 -> wire[at] = order_replace_request_message_record.cl_ord_id[order_replace_request_message_at]; at = at + 1; order_replace_request_message_at = order_replace_request_message_at + 1
  :: else -> break
  od;
  order_replace_request_message_at = 0;
  do
  :: order_replace_request_message_at < 8 -> wire[at] = order_replace_request_message_record.order_id[order_replace_request_message_at]; at = at + 1; order_replace_request_message_at = order_replace_request_message_at + 1
  :: else -> break
  od;
  order_replace_request_message_at = 0;
  do
  :: order_replace_request_message_at < 8 -> wire[at] = order_replace_request_message_record.orig_cl_ord_id[order_replace_request_message_at]; at = at + 1; order_replace_request_message_at = order_replace_request_message_at + 1
  :: else -> break
  od;
  order_replace_request_message_at = 0;
  do
  :: order_replace_request_message_at < 8 -> wire[at] = order_replace_request_message_record.price[order_replace_request_message_at]; at = at + 1; order_replace_request_message_at = order_replace_request_message_at + 1
  :: else -> break
  od;
  order_replace_request_message_at = 0;
  do
  :: order_replace_request_message_at < 8 -> wire[at] = order_replace_request_message_record.order_qty[order_replace_request_message_at]; at = at + 1; order_replace_request_message_at = order_replace_request_message_at + 1
  :: else -> break
  od;
  wire[at] = order_replace_request_message_record.side; at = at + 1;
  order_replace_request_message_at = 0;
  do
  :: order_replace_request_message_at < 12 -> wire[at] = order_replace_request_message_record.account[order_replace_request_message_at]; at = at + 1; order_replace_request_message_at = order_replace_request_message_at + 1
  :: else -> break
  od;
  order_replace_request_message_at = 0;
  do
  :: order_replace_request_message_at < 12 -> wire[at] = order_replace_request_message_record.secondary_cl_ord_id[order_replace_request_message_at]; at = at + 1; order_replace_request_message_at = order_replace_request_message_at + 1
  :: else -> break
  od;
  order_replace_request_message_at = 0;
  do
  :: order_replace_request_message_at < 12 -> wire[at] = order_replace_request_message_record.client_code[order_replace_request_message_at]; at = at + 1; order_replace_request_message_at = order_replace_request_message_at + 1
  :: else -> break
  od;
  order_replace_request_message_at = 0;
  do
  :: order_replace_request_message_at < 4 -> wire[at] = order_replace_request_message_record.board[order_replace_request_message_at]; at = at + 1; order_replace_request_message_at = order_replace_request_message_at + 1
  :: else -> break
  od;
  order_replace_request_message_at = 0;
  do
  :: order_replace_request_message_at < 12 -> wire[at] = order_replace_request_message_record.symbol[order_replace_request_message_at]; at = at + 1; order_replace_request_message_at = order_replace_request_message_at + 1
  :: else -> break
  od;
  order_replace_request_message_at = 0;
  do
  :: order_replace_request_message_at < 20 -> wire[at] = order_replace_request_message_record.broker_ref[order_replace_request_message_at]; at = at + 1; order_replace_request_message_at = order_replace_request_message_at + 1
  :: else -> break
  od;
  wire[at] = order_replace_request_message_record.compliance_id; at = at + 1;
  skip
}

/* Order Replace Request Message off the wire, 122 bytes from where the cursor stands */
inline decode_order_replace_request_message(order_replace_request_message_record) {
  order_replace_request_message_at = 0;
  do
  :: order_replace_request_message_at < 8 -> order_replace_request_message_record.sending_time[order_replace_request_message_at] = wire[at]; at = at + 1; order_replace_request_message_at = order_replace_request_message_at + 1
  :: else -> break
  od;
  order_replace_request_message_at = 0;
  do
  :: order_replace_request_message_at < 8 -> order_replace_request_message_record.cl_ord_id[order_replace_request_message_at] = wire[at]; at = at + 1; order_replace_request_message_at = order_replace_request_message_at + 1
  :: else -> break
  od;
  order_replace_request_message_at = 0;
  do
  :: order_replace_request_message_at < 8 -> order_replace_request_message_record.order_id[order_replace_request_message_at] = wire[at]; at = at + 1; order_replace_request_message_at = order_replace_request_message_at + 1
  :: else -> break
  od;
  order_replace_request_message_at = 0;
  do
  :: order_replace_request_message_at < 8 -> order_replace_request_message_record.orig_cl_ord_id[order_replace_request_message_at] = wire[at]; at = at + 1; order_replace_request_message_at = order_replace_request_message_at + 1
  :: else -> break
  od;
  order_replace_request_message_at = 0;
  do
  :: order_replace_request_message_at < 8 -> order_replace_request_message_record.price[order_replace_request_message_at] = wire[at]; at = at + 1; order_replace_request_message_at = order_replace_request_message_at + 1
  :: else -> break
  od;
  order_replace_request_message_at = 0;
  do
  :: order_replace_request_message_at < 8 -> order_replace_request_message_record.order_qty[order_replace_request_message_at] = wire[at]; at = at + 1; order_replace_request_message_at = order_replace_request_message_at + 1
  :: else -> break
  od;
  order_replace_request_message_record.side = wire[at]; at = at + 1;
  order_replace_request_message_at = 0;
  do
  :: order_replace_request_message_at < 12 -> order_replace_request_message_record.account[order_replace_request_message_at] = wire[at]; at = at + 1; order_replace_request_message_at = order_replace_request_message_at + 1
  :: else -> break
  od;
  order_replace_request_message_at = 0;
  do
  :: order_replace_request_message_at < 12 -> order_replace_request_message_record.secondary_cl_ord_id[order_replace_request_message_at] = wire[at]; at = at + 1; order_replace_request_message_at = order_replace_request_message_at + 1
  :: else -> break
  od;
  order_replace_request_message_at = 0;
  do
  :: order_replace_request_message_at < 12 -> order_replace_request_message_record.client_code[order_replace_request_message_at] = wire[at]; at = at + 1; order_replace_request_message_at = order_replace_request_message_at + 1
  :: else -> break
  od;
  order_replace_request_message_at = 0;
  do
  :: order_replace_request_message_at < 4 -> order_replace_request_message_record.board[order_replace_request_message_at] = wire[at]; at = at + 1; order_replace_request_message_at = order_replace_request_message_at + 1
  :: else -> break
  od;
  order_replace_request_message_at = 0;
  do
  :: order_replace_request_message_at < 12 -> order_replace_request_message_record.symbol[order_replace_request_message_at] = wire[at]; at = at + 1; order_replace_request_message_at = order_replace_request_message_at + 1
  :: else -> break
  od;
  order_replace_request_message_at = 0;
  do
  :: order_replace_request_message_at < 20 -> order_replace_request_message_record.broker_ref[order_replace_request_message_at] = wire[at]; at = at + 1; order_replace_request_message_at = order_replace_request_message_at + 1
  :: else -> break
  od;
  order_replace_request_message_record.compliance_id = wire[at]; at = at + 1;
  skip
}

/* what was read of Order Replace Request Message is what was written, byte for byte */
inline equal_order_replace_request_message(order_replace_request_message_read, order_replace_request_message_written) {
  order_replace_request_message_at = 0;
  do
  :: order_replace_request_message_at < 8 -> assert(order_replace_request_message_read.sending_time[order_replace_request_message_at] == order_replace_request_message_written.sending_time[order_replace_request_message_at]); order_replace_request_message_at = order_replace_request_message_at + 1
  :: else -> break
  od;
  order_replace_request_message_at = 0;
  do
  :: order_replace_request_message_at < 8 -> assert(order_replace_request_message_read.cl_ord_id[order_replace_request_message_at] == order_replace_request_message_written.cl_ord_id[order_replace_request_message_at]); order_replace_request_message_at = order_replace_request_message_at + 1
  :: else -> break
  od;
  order_replace_request_message_at = 0;
  do
  :: order_replace_request_message_at < 8 -> assert(order_replace_request_message_read.order_id[order_replace_request_message_at] == order_replace_request_message_written.order_id[order_replace_request_message_at]); order_replace_request_message_at = order_replace_request_message_at + 1
  :: else -> break
  od;
  order_replace_request_message_at = 0;
  do
  :: order_replace_request_message_at < 8 -> assert(order_replace_request_message_read.orig_cl_ord_id[order_replace_request_message_at] == order_replace_request_message_written.orig_cl_ord_id[order_replace_request_message_at]); order_replace_request_message_at = order_replace_request_message_at + 1
  :: else -> break
  od;
  order_replace_request_message_at = 0;
  do
  :: order_replace_request_message_at < 8 -> assert(order_replace_request_message_read.price[order_replace_request_message_at] == order_replace_request_message_written.price[order_replace_request_message_at]); order_replace_request_message_at = order_replace_request_message_at + 1
  :: else -> break
  od;
  order_replace_request_message_at = 0;
  do
  :: order_replace_request_message_at < 8 -> assert(order_replace_request_message_read.order_qty[order_replace_request_message_at] == order_replace_request_message_written.order_qty[order_replace_request_message_at]); order_replace_request_message_at = order_replace_request_message_at + 1
  :: else -> break
  od;
  assert(order_replace_request_message_read.side == order_replace_request_message_written.side);
  order_replace_request_message_at = 0;
  do
  :: order_replace_request_message_at < 12 -> assert(order_replace_request_message_read.account[order_replace_request_message_at] == order_replace_request_message_written.account[order_replace_request_message_at]); order_replace_request_message_at = order_replace_request_message_at + 1
  :: else -> break
  od;
  order_replace_request_message_at = 0;
  do
  :: order_replace_request_message_at < 12 -> assert(order_replace_request_message_read.secondary_cl_ord_id[order_replace_request_message_at] == order_replace_request_message_written.secondary_cl_ord_id[order_replace_request_message_at]); order_replace_request_message_at = order_replace_request_message_at + 1
  :: else -> break
  od;
  order_replace_request_message_at = 0;
  do
  :: order_replace_request_message_at < 12 -> assert(order_replace_request_message_read.client_code[order_replace_request_message_at] == order_replace_request_message_written.client_code[order_replace_request_message_at]); order_replace_request_message_at = order_replace_request_message_at + 1
  :: else -> break
  od;
  order_replace_request_message_at = 0;
  do
  :: order_replace_request_message_at < 4 -> assert(order_replace_request_message_read.board[order_replace_request_message_at] == order_replace_request_message_written.board[order_replace_request_message_at]); order_replace_request_message_at = order_replace_request_message_at + 1
  :: else -> break
  od;
  order_replace_request_message_at = 0;
  do
  :: order_replace_request_message_at < 12 -> assert(order_replace_request_message_read.symbol[order_replace_request_message_at] == order_replace_request_message_written.symbol[order_replace_request_message_at]); order_replace_request_message_at = order_replace_request_message_at + 1
  :: else -> break
  od;
  order_replace_request_message_at = 0;
  do
  :: order_replace_request_message_at < 20 -> assert(order_replace_request_message_read.broker_ref[order_replace_request_message_at] == order_replace_request_message_written.broker_ref[order_replace_request_message_at]); order_replace_request_message_at = order_replace_request_message_at + 1
  :: else -> break
  od;
  assert(order_replace_request_message_read.compliance_id == order_replace_request_message_written.compliance_id);
  skip
}

/* ---- What spin checks -------------------------------------------------------- */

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
    assert(at == 8);
    at = 0;
    decode_sbe_header(sbe_header_got);
    assert(at == 8);
    equal_sbe_header(sbe_header_got, sbe_header_sent)
  }
}

/* Sequence Message: encoded, read back, and compared */
proctype check_sequence_message() {
  SequenceMessage sequence_message_sent;
  SequenceMessage sequence_message_got;
  int pattern;

  if
  :: pattern = 0
  :: pattern = 1
  :: pattern = 2
  :: pattern = 3
  fi;

  if
  :: pattern == 0 -> fill_sequence_message(sequence_message_sent, 0)
  :: pattern == 1 -> fill_sequence_message(sequence_message_sent, 32)
  :: pattern == 2 -> fill_sequence_message(sequence_message_sent, 255)
  :: else -> ramp_sequence_message(sequence_message_sent, 0)
  fi;

  atomic {
    at = 0;
    encode_sequence_message(sequence_message_sent);
    assert(at == 16);
    at = 0;
    decode_sequence_message(sequence_message_got);
    assert(at == 16);
    equal_sequence_message(sequence_message_got, sequence_message_sent)
  }
}

/* Retransmit Request Message: encoded, read back, and compared */
proctype check_retransmit_request_message() {
  RetransmitRequestMessage retransmit_request_message_sent;
  RetransmitRequestMessage retransmit_request_message_got;
  int pattern;

  if
  :: pattern = 0
  :: pattern = 1
  :: pattern = 2
  :: pattern = 3
  fi;

  if
  :: pattern == 0 -> fill_retransmit_request_message(retransmit_request_message_sent, 0)
  :: pattern == 1 -> fill_retransmit_request_message(retransmit_request_message_sent, 32)
  :: pattern == 2 -> fill_retransmit_request_message(retransmit_request_message_sent, 255)
  :: else -> ramp_retransmit_request_message(retransmit_request_message_sent, 0)
  fi;

  atomic {
    at = 0;
    encode_retransmit_request_message(retransmit_request_message_sent);
    assert(at == 20);
    at = 0;
    decode_retransmit_request_message(retransmit_request_message_got);
    assert(at == 20);
    equal_retransmit_request_message(retransmit_request_message_got, retransmit_request_message_sent)
  }
}

/* Terminate Message: encoded, read back, and compared */
proctype check_terminate_message() {
  TerminateMessage terminate_message_sent;
  TerminateMessage terminate_message_got;
  int pattern;

  if
  :: pattern = 0
  :: pattern = 1
  :: pattern = 2
  :: pattern = 3
  fi;

  if
  :: pattern == 0 -> fill_terminate_message(terminate_message_sent, 0)
  :: pattern == 1 -> fill_terminate_message(terminate_message_sent, 32)
  :: pattern == 2 -> fill_terminate_message(terminate_message_sent, 255)
  :: else -> ramp_terminate_message(terminate_message_sent, 0)
  fi;

  atomic {
    at = 0;
    encode_terminate_message(terminate_message_sent);
    assert(at == 9);
    at = 0;
    decode_terminate_message(terminate_message_got);
    assert(at == 9);
    equal_terminate_message(terminate_message_got, terminate_message_sent)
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
    assert(at == 30);
    at = 0;
    decode_establish_message(establish_message_got);
    assert(at == 30);
    equal_establish_message(establish_message_got, establish_message_sent)
  }
}

/* Change Password Message: encoded, read back, and compared */
proctype check_change_password_message() {
  ChangePasswordMessage change_password_message_sent;
  ChangePasswordMessage change_password_message_got;
  int pattern;

  if
  :: pattern = 0
  :: pattern = 1
  :: pattern = 2
  :: pattern = 3
  fi;

  if
  :: pattern == 0 -> fill_change_password_message(change_password_message_sent, 0)
  :: pattern == 1 -> fill_change_password_message(change_password_message_sent, 32)
  :: pattern == 2 -> fill_change_password_message(change_password_message_sent, 255)
  :: else -> ramp_change_password_message(change_password_message_sent, 0)
  fi;

  atomic {
    at = 0;
    encode_change_password_message(change_password_message_sent);
    assert(at == 24);
    at = 0;
    decode_change_password_message(change_password_message_got);
    assert(at == 24);
    equal_change_password_message(change_password_message_got, change_password_message_sent)
  }
}

/* New Order Single Message: encoded, read back, and compared */
proctype check_new_order_single_message() {
  NewOrderSingleMessage new_order_single_message_sent;
  NewOrderSingleMessage new_order_single_message_got;
  int pattern;

  if
  :: pattern = 0
  :: pattern = 1
  :: pattern = 2
  :: pattern = 3
  fi;

  if
  :: pattern == 0 -> fill_new_order_single_message(new_order_single_message_sent, 0)
  :: pattern == 1 -> fill_new_order_single_message(new_order_single_message_sent, 32)
  :: pattern == 2 -> fill_new_order_single_message(new_order_single_message_sent, 255)
  :: else -> ramp_new_order_single_message(new_order_single_message_sent, 0)
  fi;

  atomic {
    at = 0;
    encode_new_order_single_message(new_order_single_message_sent);
    assert(at == 136);
    at = 0;
    decode_new_order_single_message(new_order_single_message_got);
    assert(at == 136);
    equal_new_order_single_message(new_order_single_message_got, new_order_single_message_sent)
  }
}

/* Order Cancel Request Message: encoded, read back, and compared */
proctype check_order_cancel_request_message() {
  OrderCancelRequestMessage order_cancel_request_message_sent;
  OrderCancelRequestMessage order_cancel_request_message_got;
  int pattern;

  if
  :: pattern = 0
  :: pattern = 1
  :: pattern = 2
  :: pattern = 3
  fi;

  if
  :: pattern == 0 -> fill_order_cancel_request_message(order_cancel_request_message_sent, 0)
  :: pattern == 1 -> fill_order_cancel_request_message(order_cancel_request_message_sent, 32)
  :: pattern == 2 -> fill_order_cancel_request_message(order_cancel_request_message_sent, 255)
  :: else -> ramp_order_cancel_request_message(order_cancel_request_message_sent, 0)
  fi;

  atomic {
    at = 0;
    encode_order_cancel_request_message(order_cancel_request_message_sent);
    assert(at == 32);
    at = 0;
    decode_order_cancel_request_message(order_cancel_request_message_got);
    assert(at == 32);
    equal_order_cancel_request_message(order_cancel_request_message_got, order_cancel_request_message_sent)
  }
}

/* Order Mass Cancel Request Message: encoded, read back, and compared */
proctype check_order_mass_cancel_request_message() {
  OrderMassCancelRequestMessage order_mass_cancel_request_message_sent;
  OrderMassCancelRequestMessage order_mass_cancel_request_message_got;
  int pattern;

  if
  :: pattern = 0
  :: pattern = 1
  :: pattern = 2
  :: pattern = 3
  fi;

  if
  :: pattern == 0 -> fill_order_mass_cancel_request_message(order_mass_cancel_request_message_sent, 0)
  :: pattern == 1 -> fill_order_mass_cancel_request_message(order_mass_cancel_request_message_sent, 32)
  :: pattern == 2 -> fill_order_mass_cancel_request_message(order_mass_cancel_request_message_sent, 255)
  :: else -> ramp_order_mass_cancel_request_message(order_mass_cancel_request_message_sent, 0)
  fi;

  atomic {
    at = 0;
    encode_order_mass_cancel_request_message(order_mass_cancel_request_message_sent);
    assert(at == 69);
    at = 0;
    decode_order_mass_cancel_request_message(order_mass_cancel_request_message_got);
    assert(at == 69);
    equal_order_mass_cancel_request_message(order_mass_cancel_request_message_got, order_mass_cancel_request_message_sent)
  }
}

/* Order Replace Request Message: encoded, read back, and compared */
proctype check_order_replace_request_message() {
  OrderReplaceRequestMessage order_replace_request_message_sent;
  OrderReplaceRequestMessage order_replace_request_message_got;
  int pattern;

  if
  :: pattern = 0
  :: pattern = 1
  :: pattern = 2
  :: pattern = 3
  fi;

  if
  :: pattern == 0 -> fill_order_replace_request_message(order_replace_request_message_sent, 0)
  :: pattern == 1 -> fill_order_replace_request_message(order_replace_request_message_sent, 32)
  :: pattern == 2 -> fill_order_replace_request_message(order_replace_request_message_sent, 255)
  :: else -> ramp_order_replace_request_message(order_replace_request_message_sent, 0)
  fi;

  atomic {
    at = 0;
    encode_order_replace_request_message(order_replace_request_message_sent);
    assert(at == 122);
    at = 0;
    decode_order_replace_request_message(order_replace_request_message_got);
    assert(at == 122);
    equal_order_replace_request_message(order_replace_request_message_got, order_replace_request_message_sent)
  }
}

/* one checking process, chosen nondeterministically, so every one of them runs */
init {
  if
  :: run check_sbe_header()
  :: run check_sequence_message()
  :: run check_retransmit_request_message()
  :: run check_terminate_message()
  :: run check_establish_message()
  :: run check_change_password_message()
  :: run check_new_order_single_message()
  :: run check_order_cancel_request_message()
  :: run check_order_mass_cancel_request_message()
  :: run check_order_replace_request_message()
  fi
}
