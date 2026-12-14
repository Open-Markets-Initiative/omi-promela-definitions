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
#define WIRE 241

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

/* ---- Retransmission Message: 28 bytes ---------------------------------------- */

/* RetransmissionMessage */
typedef RetransmissionMessage {
  byte sending_time[8];
  byte request_timestamp[8];
  byte next_seq_no[8];
  byte count[4]
};

int retransmission_message_at;

/* every byte of Retransmission Message set to one value */
inline fill_retransmission_message(retransmission_message_record, retransmission_message_value) {
  retransmission_message_at = 0;
  do
  :: retransmission_message_at < 8 -> retransmission_message_record.sending_time[retransmission_message_at] = retransmission_message_value; retransmission_message_at = retransmission_message_at + 1
  :: else -> break
  od;
  retransmission_message_at = 0;
  do
  :: retransmission_message_at < 8 -> retransmission_message_record.request_timestamp[retransmission_message_at] = retransmission_message_value; retransmission_message_at = retransmission_message_at + 1
  :: else -> break
  od;
  retransmission_message_at = 0;
  do
  :: retransmission_message_at < 8 -> retransmission_message_record.next_seq_no[retransmission_message_at] = retransmission_message_value; retransmission_message_at = retransmission_message_at + 1
  :: else -> break
  od;
  retransmission_message_at = 0;
  do
  :: retransmission_message_at < 4 -> retransmission_message_record.count[retransmission_message_at] = retransmission_message_value; retransmission_message_at = retransmission_message_at + 1
  :: else -> break
  od;
  skip
}

/* each byte of Retransmission Message set to where it lies, so a field read out of place says so */
inline ramp_retransmission_message(retransmission_message_record, retransmission_message_base) {
  retransmission_message_at = 0;
  do
  :: retransmission_message_at < 8 -> retransmission_message_record.sending_time[retransmission_message_at] = (retransmission_message_base + 0 + retransmission_message_at + 1) % 256; retransmission_message_at = retransmission_message_at + 1
  :: else -> break
  od;
  retransmission_message_at = 0;
  do
  :: retransmission_message_at < 8 -> retransmission_message_record.request_timestamp[retransmission_message_at] = (retransmission_message_base + 8 + retransmission_message_at + 1) % 256; retransmission_message_at = retransmission_message_at + 1
  :: else -> break
  od;
  retransmission_message_at = 0;
  do
  :: retransmission_message_at < 8 -> retransmission_message_record.next_seq_no[retransmission_message_at] = (retransmission_message_base + 16 + retransmission_message_at + 1) % 256; retransmission_message_at = retransmission_message_at + 1
  :: else -> break
  od;
  retransmission_message_at = 0;
  do
  :: retransmission_message_at < 4 -> retransmission_message_record.count[retransmission_message_at] = (retransmission_message_base + 24 + retransmission_message_at + 1) % 256; retransmission_message_at = retransmission_message_at + 1
  :: else -> break
  od;
  skip
}

/* Retransmission Message to the wire, 28 bytes from where the cursor stands */
inline encode_retransmission_message(retransmission_message_record) {
  retransmission_message_at = 0;
  do
  :: retransmission_message_at < 8 -> wire[at] = retransmission_message_record.sending_time[retransmission_message_at]; at = at + 1; retransmission_message_at = retransmission_message_at + 1
  :: else -> break
  od;
  retransmission_message_at = 0;
  do
  :: retransmission_message_at < 8 -> wire[at] = retransmission_message_record.request_timestamp[retransmission_message_at]; at = at + 1; retransmission_message_at = retransmission_message_at + 1
  :: else -> break
  od;
  retransmission_message_at = 0;
  do
  :: retransmission_message_at < 8 -> wire[at] = retransmission_message_record.next_seq_no[retransmission_message_at]; at = at + 1; retransmission_message_at = retransmission_message_at + 1
  :: else -> break
  od;
  retransmission_message_at = 0;
  do
  :: retransmission_message_at < 4 -> wire[at] = retransmission_message_record.count[retransmission_message_at]; at = at + 1; retransmission_message_at = retransmission_message_at + 1
  :: else -> break
  od;
  skip
}

/* Retransmission Message off the wire, 28 bytes from where the cursor stands */
inline decode_retransmission_message(retransmission_message_record) {
  retransmission_message_at = 0;
  do
  :: retransmission_message_at < 8 -> retransmission_message_record.sending_time[retransmission_message_at] = wire[at]; at = at + 1; retransmission_message_at = retransmission_message_at + 1
  :: else -> break
  od;
  retransmission_message_at = 0;
  do
  :: retransmission_message_at < 8 -> retransmission_message_record.request_timestamp[retransmission_message_at] = wire[at]; at = at + 1; retransmission_message_at = retransmission_message_at + 1
  :: else -> break
  od;
  retransmission_message_at = 0;
  do
  :: retransmission_message_at < 8 -> retransmission_message_record.next_seq_no[retransmission_message_at] = wire[at]; at = at + 1; retransmission_message_at = retransmission_message_at + 1
  :: else -> break
  od;
  retransmission_message_at = 0;
  do
  :: retransmission_message_at < 4 -> retransmission_message_record.count[retransmission_message_at] = wire[at]; at = at + 1; retransmission_message_at = retransmission_message_at + 1
  :: else -> break
  od;
  skip
}

/* what was read of Retransmission Message is what was written, byte for byte */
inline equal_retransmission_message(retransmission_message_read, retransmission_message_written) {
  retransmission_message_at = 0;
  do
  :: retransmission_message_at < 8 -> assert(retransmission_message_read.sending_time[retransmission_message_at] == retransmission_message_written.sending_time[retransmission_message_at]); retransmission_message_at = retransmission_message_at + 1
  :: else -> break
  od;
  retransmission_message_at = 0;
  do
  :: retransmission_message_at < 8 -> assert(retransmission_message_read.request_timestamp[retransmission_message_at] == retransmission_message_written.request_timestamp[retransmission_message_at]); retransmission_message_at = retransmission_message_at + 1
  :: else -> break
  od;
  retransmission_message_at = 0;
  do
  :: retransmission_message_at < 8 -> assert(retransmission_message_read.next_seq_no[retransmission_message_at] == retransmission_message_written.next_seq_no[retransmission_message_at]); retransmission_message_at = retransmission_message_at + 1
  :: else -> break
  od;
  retransmission_message_at = 0;
  do
  :: retransmission_message_at < 4 -> assert(retransmission_message_read.count[retransmission_message_at] == retransmission_message_written.count[retransmission_message_at]); retransmission_message_at = retransmission_message_at + 1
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

/* ---- Session Reject Message: 21 bytes ---------------------------------------- */

/* SessionRejectMessage */
typedef SessionRejectMessage {
  byte sending_time[8];
  byte cl_ord_id[8];
  byte ref_tag_id[4];
  byte session_reject_reason
};

int session_reject_message_at;

/* every byte of Session Reject Message set to one value */
inline fill_session_reject_message(session_reject_message_record, session_reject_message_value) {
  session_reject_message_at = 0;
  do
  :: session_reject_message_at < 8 -> session_reject_message_record.sending_time[session_reject_message_at] = session_reject_message_value; session_reject_message_at = session_reject_message_at + 1
  :: else -> break
  od;
  session_reject_message_at = 0;
  do
  :: session_reject_message_at < 8 -> session_reject_message_record.cl_ord_id[session_reject_message_at] = session_reject_message_value; session_reject_message_at = session_reject_message_at + 1
  :: else -> break
  od;
  session_reject_message_at = 0;
  do
  :: session_reject_message_at < 4 -> session_reject_message_record.ref_tag_id[session_reject_message_at] = session_reject_message_value; session_reject_message_at = session_reject_message_at + 1
  :: else -> break
  od;
  session_reject_message_record.session_reject_reason = session_reject_message_value;
  skip
}

/* each byte of Session Reject Message set to where it lies, so a field read out of place says so */
inline ramp_session_reject_message(session_reject_message_record, session_reject_message_base) {
  session_reject_message_at = 0;
  do
  :: session_reject_message_at < 8 -> session_reject_message_record.sending_time[session_reject_message_at] = (session_reject_message_base + 0 + session_reject_message_at + 1) % 256; session_reject_message_at = session_reject_message_at + 1
  :: else -> break
  od;
  session_reject_message_at = 0;
  do
  :: session_reject_message_at < 8 -> session_reject_message_record.cl_ord_id[session_reject_message_at] = (session_reject_message_base + 8 + session_reject_message_at + 1) % 256; session_reject_message_at = session_reject_message_at + 1
  :: else -> break
  od;
  session_reject_message_at = 0;
  do
  :: session_reject_message_at < 4 -> session_reject_message_record.ref_tag_id[session_reject_message_at] = (session_reject_message_base + 16 + session_reject_message_at + 1) % 256; session_reject_message_at = session_reject_message_at + 1
  :: else -> break
  od;
  session_reject_message_record.session_reject_reason = (session_reject_message_base + 20 + 1) % 256;
  skip
}

/* Session Reject Message to the wire, 21 bytes from where the cursor stands */
inline encode_session_reject_message(session_reject_message_record) {
  session_reject_message_at = 0;
  do
  :: session_reject_message_at < 8 -> wire[at] = session_reject_message_record.sending_time[session_reject_message_at]; at = at + 1; session_reject_message_at = session_reject_message_at + 1
  :: else -> break
  od;
  session_reject_message_at = 0;
  do
  :: session_reject_message_at < 8 -> wire[at] = session_reject_message_record.cl_ord_id[session_reject_message_at]; at = at + 1; session_reject_message_at = session_reject_message_at + 1
  :: else -> break
  od;
  session_reject_message_at = 0;
  do
  :: session_reject_message_at < 4 -> wire[at] = session_reject_message_record.ref_tag_id[session_reject_message_at]; at = at + 1; session_reject_message_at = session_reject_message_at + 1
  :: else -> break
  od;
  wire[at] = session_reject_message_record.session_reject_reason; at = at + 1;
  skip
}

/* Session Reject Message off the wire, 21 bytes from where the cursor stands */
inline decode_session_reject_message(session_reject_message_record) {
  session_reject_message_at = 0;
  do
  :: session_reject_message_at < 8 -> session_reject_message_record.sending_time[session_reject_message_at] = wire[at]; at = at + 1; session_reject_message_at = session_reject_message_at + 1
  :: else -> break
  od;
  session_reject_message_at = 0;
  do
  :: session_reject_message_at < 8 -> session_reject_message_record.cl_ord_id[session_reject_message_at] = wire[at]; at = at + 1; session_reject_message_at = session_reject_message_at + 1
  :: else -> break
  od;
  session_reject_message_at = 0;
  do
  :: session_reject_message_at < 4 -> session_reject_message_record.ref_tag_id[session_reject_message_at] = wire[at]; at = at + 1; session_reject_message_at = session_reject_message_at + 1
  :: else -> break
  od;
  session_reject_message_record.session_reject_reason = wire[at]; at = at + 1;
  skip
}

/* what was read of Session Reject Message is what was written, byte for byte */
inline equal_session_reject_message(session_reject_message_read, session_reject_message_written) {
  session_reject_message_at = 0;
  do
  :: session_reject_message_at < 8 -> assert(session_reject_message_read.sending_time[session_reject_message_at] == session_reject_message_written.sending_time[session_reject_message_at]); session_reject_message_at = session_reject_message_at + 1
  :: else -> break
  od;
  session_reject_message_at = 0;
  do
  :: session_reject_message_at < 8 -> assert(session_reject_message_read.cl_ord_id[session_reject_message_at] == session_reject_message_written.cl_ord_id[session_reject_message_at]); session_reject_message_at = session_reject_message_at + 1
  :: else -> break
  od;
  session_reject_message_at = 0;
  do
  :: session_reject_message_at < 4 -> assert(session_reject_message_read.ref_tag_id[session_reject_message_at] == session_reject_message_written.ref_tag_id[session_reject_message_at]); session_reject_message_at = session_reject_message_at + 1
  :: else -> break
  od;
  assert(session_reject_message_read.session_reject_reason == session_reject_message_written.session_reject_reason);
  skip
}

/* ---- Establishment Ack Message: 34 bytes ------------------------------------- */

/* EstablishmentAckMessage */
typedef EstablishmentAckMessage {
  byte sending_time[8];
  byte time_stamp[8];
  byte request_time[8];
  byte next_seq_no[8];
  byte keep_alive_interval[2]
};

int establishment_ack_message_at;

/* every byte of Establishment Ack Message set to one value */
inline fill_establishment_ack_message(establishment_ack_message_record, establishment_ack_message_value) {
  establishment_ack_message_at = 0;
  do
  :: establishment_ack_message_at < 8 -> establishment_ack_message_record.sending_time[establishment_ack_message_at] = establishment_ack_message_value; establishment_ack_message_at = establishment_ack_message_at + 1
  :: else -> break
  od;
  establishment_ack_message_at = 0;
  do
  :: establishment_ack_message_at < 8 -> establishment_ack_message_record.time_stamp[establishment_ack_message_at] = establishment_ack_message_value; establishment_ack_message_at = establishment_ack_message_at + 1
  :: else -> break
  od;
  establishment_ack_message_at = 0;
  do
  :: establishment_ack_message_at < 8 -> establishment_ack_message_record.request_time[establishment_ack_message_at] = establishment_ack_message_value; establishment_ack_message_at = establishment_ack_message_at + 1
  :: else -> break
  od;
  establishment_ack_message_at = 0;
  do
  :: establishment_ack_message_at < 8 -> establishment_ack_message_record.next_seq_no[establishment_ack_message_at] = establishment_ack_message_value; establishment_ack_message_at = establishment_ack_message_at + 1
  :: else -> break
  od;
  establishment_ack_message_at = 0;
  do
  :: establishment_ack_message_at < 2 -> establishment_ack_message_record.keep_alive_interval[establishment_ack_message_at] = establishment_ack_message_value; establishment_ack_message_at = establishment_ack_message_at + 1
  :: else -> break
  od;
  skip
}

/* each byte of Establishment Ack Message set to where it lies, so a field read out of place says so */
inline ramp_establishment_ack_message(establishment_ack_message_record, establishment_ack_message_base) {
  establishment_ack_message_at = 0;
  do
  :: establishment_ack_message_at < 8 -> establishment_ack_message_record.sending_time[establishment_ack_message_at] = (establishment_ack_message_base + 0 + establishment_ack_message_at + 1) % 256; establishment_ack_message_at = establishment_ack_message_at + 1
  :: else -> break
  od;
  establishment_ack_message_at = 0;
  do
  :: establishment_ack_message_at < 8 -> establishment_ack_message_record.time_stamp[establishment_ack_message_at] = (establishment_ack_message_base + 8 + establishment_ack_message_at + 1) % 256; establishment_ack_message_at = establishment_ack_message_at + 1
  :: else -> break
  od;
  establishment_ack_message_at = 0;
  do
  :: establishment_ack_message_at < 8 -> establishment_ack_message_record.request_time[establishment_ack_message_at] = (establishment_ack_message_base + 16 + establishment_ack_message_at + 1) % 256; establishment_ack_message_at = establishment_ack_message_at + 1
  :: else -> break
  od;
  establishment_ack_message_at = 0;
  do
  :: establishment_ack_message_at < 8 -> establishment_ack_message_record.next_seq_no[establishment_ack_message_at] = (establishment_ack_message_base + 24 + establishment_ack_message_at + 1) % 256; establishment_ack_message_at = establishment_ack_message_at + 1
  :: else -> break
  od;
  establishment_ack_message_at = 0;
  do
  :: establishment_ack_message_at < 2 -> establishment_ack_message_record.keep_alive_interval[establishment_ack_message_at] = (establishment_ack_message_base + 32 + establishment_ack_message_at + 1) % 256; establishment_ack_message_at = establishment_ack_message_at + 1
  :: else -> break
  od;
  skip
}

/* Establishment Ack Message to the wire, 34 bytes from where the cursor stands */
inline encode_establishment_ack_message(establishment_ack_message_record) {
  establishment_ack_message_at = 0;
  do
  :: establishment_ack_message_at < 8 -> wire[at] = establishment_ack_message_record.sending_time[establishment_ack_message_at]; at = at + 1; establishment_ack_message_at = establishment_ack_message_at + 1
  :: else -> break
  od;
  establishment_ack_message_at = 0;
  do
  :: establishment_ack_message_at < 8 -> wire[at] = establishment_ack_message_record.time_stamp[establishment_ack_message_at]; at = at + 1; establishment_ack_message_at = establishment_ack_message_at + 1
  :: else -> break
  od;
  establishment_ack_message_at = 0;
  do
  :: establishment_ack_message_at < 8 -> wire[at] = establishment_ack_message_record.request_time[establishment_ack_message_at]; at = at + 1; establishment_ack_message_at = establishment_ack_message_at + 1
  :: else -> break
  od;
  establishment_ack_message_at = 0;
  do
  :: establishment_ack_message_at < 8 -> wire[at] = establishment_ack_message_record.next_seq_no[establishment_ack_message_at]; at = at + 1; establishment_ack_message_at = establishment_ack_message_at + 1
  :: else -> break
  od;
  establishment_ack_message_at = 0;
  do
  :: establishment_ack_message_at < 2 -> wire[at] = establishment_ack_message_record.keep_alive_interval[establishment_ack_message_at]; at = at + 1; establishment_ack_message_at = establishment_ack_message_at + 1
  :: else -> break
  od;
  skip
}

/* Establishment Ack Message off the wire, 34 bytes from where the cursor stands */
inline decode_establishment_ack_message(establishment_ack_message_record) {
  establishment_ack_message_at = 0;
  do
  :: establishment_ack_message_at < 8 -> establishment_ack_message_record.sending_time[establishment_ack_message_at] = wire[at]; at = at + 1; establishment_ack_message_at = establishment_ack_message_at + 1
  :: else -> break
  od;
  establishment_ack_message_at = 0;
  do
  :: establishment_ack_message_at < 8 -> establishment_ack_message_record.time_stamp[establishment_ack_message_at] = wire[at]; at = at + 1; establishment_ack_message_at = establishment_ack_message_at + 1
  :: else -> break
  od;
  establishment_ack_message_at = 0;
  do
  :: establishment_ack_message_at < 8 -> establishment_ack_message_record.request_time[establishment_ack_message_at] = wire[at]; at = at + 1; establishment_ack_message_at = establishment_ack_message_at + 1
  :: else -> break
  od;
  establishment_ack_message_at = 0;
  do
  :: establishment_ack_message_at < 8 -> establishment_ack_message_record.next_seq_no[establishment_ack_message_at] = wire[at]; at = at + 1; establishment_ack_message_at = establishment_ack_message_at + 1
  :: else -> break
  od;
  establishment_ack_message_at = 0;
  do
  :: establishment_ack_message_at < 2 -> establishment_ack_message_record.keep_alive_interval[establishment_ack_message_at] = wire[at]; at = at + 1; establishment_ack_message_at = establishment_ack_message_at + 1
  :: else -> break
  od;
  skip
}

/* what was read of Establishment Ack Message is what was written, byte for byte */
inline equal_establishment_ack_message(establishment_ack_message_read, establishment_ack_message_written) {
  establishment_ack_message_at = 0;
  do
  :: establishment_ack_message_at < 8 -> assert(establishment_ack_message_read.sending_time[establishment_ack_message_at] == establishment_ack_message_written.sending_time[establishment_ack_message_at]); establishment_ack_message_at = establishment_ack_message_at + 1
  :: else -> break
  od;
  establishment_ack_message_at = 0;
  do
  :: establishment_ack_message_at < 8 -> assert(establishment_ack_message_read.time_stamp[establishment_ack_message_at] == establishment_ack_message_written.time_stamp[establishment_ack_message_at]); establishment_ack_message_at = establishment_ack_message_at + 1
  :: else -> break
  od;
  establishment_ack_message_at = 0;
  do
  :: establishment_ack_message_at < 8 -> assert(establishment_ack_message_read.request_time[establishment_ack_message_at] == establishment_ack_message_written.request_time[establishment_ack_message_at]); establishment_ack_message_at = establishment_ack_message_at + 1
  :: else -> break
  od;
  establishment_ack_message_at = 0;
  do
  :: establishment_ack_message_at < 8 -> assert(establishment_ack_message_read.next_seq_no[establishment_ack_message_at] == establishment_ack_message_written.next_seq_no[establishment_ack_message_at]); establishment_ack_message_at = establishment_ack_message_at + 1
  :: else -> break
  od;
  establishment_ack_message_at = 0;
  do
  :: establishment_ack_message_at < 2 -> assert(establishment_ack_message_read.keep_alive_interval[establishment_ack_message_at] == establishment_ack_message_written.keep_alive_interval[establishment_ack_message_at]); establishment_ack_message_at = establishment_ack_message_at + 1
  :: else -> break
  od;
  skip
}

/* ---- Establishment Reject Message: 26 bytes ---------------------------------- */

/* EstablishmentRejectMessage */
typedef EstablishmentRejectMessage {
  byte sending_time[8];
  byte time_stamp[8];
  byte request_time[8];
  byte establishment_reject_code[2]
};

int establishment_reject_message_at;

/* every byte of Establishment Reject Message set to one value */
inline fill_establishment_reject_message(establishment_reject_message_record, establishment_reject_message_value) {
  establishment_reject_message_at = 0;
  do
  :: establishment_reject_message_at < 8 -> establishment_reject_message_record.sending_time[establishment_reject_message_at] = establishment_reject_message_value; establishment_reject_message_at = establishment_reject_message_at + 1
  :: else -> break
  od;
  establishment_reject_message_at = 0;
  do
  :: establishment_reject_message_at < 8 -> establishment_reject_message_record.time_stamp[establishment_reject_message_at] = establishment_reject_message_value; establishment_reject_message_at = establishment_reject_message_at + 1
  :: else -> break
  od;
  establishment_reject_message_at = 0;
  do
  :: establishment_reject_message_at < 8 -> establishment_reject_message_record.request_time[establishment_reject_message_at] = establishment_reject_message_value; establishment_reject_message_at = establishment_reject_message_at + 1
  :: else -> break
  od;
  establishment_reject_message_at = 0;
  do
  :: establishment_reject_message_at < 2 -> establishment_reject_message_record.establishment_reject_code[establishment_reject_message_at] = establishment_reject_message_value; establishment_reject_message_at = establishment_reject_message_at + 1
  :: else -> break
  od;
  skip
}

/* each byte of Establishment Reject Message set to where it lies, so a field read out of place says so */
inline ramp_establishment_reject_message(establishment_reject_message_record, establishment_reject_message_base) {
  establishment_reject_message_at = 0;
  do
  :: establishment_reject_message_at < 8 -> establishment_reject_message_record.sending_time[establishment_reject_message_at] = (establishment_reject_message_base + 0 + establishment_reject_message_at + 1) % 256; establishment_reject_message_at = establishment_reject_message_at + 1
  :: else -> break
  od;
  establishment_reject_message_at = 0;
  do
  :: establishment_reject_message_at < 8 -> establishment_reject_message_record.time_stamp[establishment_reject_message_at] = (establishment_reject_message_base + 8 + establishment_reject_message_at + 1) % 256; establishment_reject_message_at = establishment_reject_message_at + 1
  :: else -> break
  od;
  establishment_reject_message_at = 0;
  do
  :: establishment_reject_message_at < 8 -> establishment_reject_message_record.request_time[establishment_reject_message_at] = (establishment_reject_message_base + 16 + establishment_reject_message_at + 1) % 256; establishment_reject_message_at = establishment_reject_message_at + 1
  :: else -> break
  od;
  establishment_reject_message_at = 0;
  do
  :: establishment_reject_message_at < 2 -> establishment_reject_message_record.establishment_reject_code[establishment_reject_message_at] = (establishment_reject_message_base + 24 + establishment_reject_message_at + 1) % 256; establishment_reject_message_at = establishment_reject_message_at + 1
  :: else -> break
  od;
  skip
}

/* Establishment Reject Message to the wire, 26 bytes from where the cursor stands */
inline encode_establishment_reject_message(establishment_reject_message_record) {
  establishment_reject_message_at = 0;
  do
  :: establishment_reject_message_at < 8 -> wire[at] = establishment_reject_message_record.sending_time[establishment_reject_message_at]; at = at + 1; establishment_reject_message_at = establishment_reject_message_at + 1
  :: else -> break
  od;
  establishment_reject_message_at = 0;
  do
  :: establishment_reject_message_at < 8 -> wire[at] = establishment_reject_message_record.time_stamp[establishment_reject_message_at]; at = at + 1; establishment_reject_message_at = establishment_reject_message_at + 1
  :: else -> break
  od;
  establishment_reject_message_at = 0;
  do
  :: establishment_reject_message_at < 8 -> wire[at] = establishment_reject_message_record.request_time[establishment_reject_message_at]; at = at + 1; establishment_reject_message_at = establishment_reject_message_at + 1
  :: else -> break
  od;
  establishment_reject_message_at = 0;
  do
  :: establishment_reject_message_at < 2 -> wire[at] = establishment_reject_message_record.establishment_reject_code[establishment_reject_message_at]; at = at + 1; establishment_reject_message_at = establishment_reject_message_at + 1
  :: else -> break
  od;
  skip
}

/* Establishment Reject Message off the wire, 26 bytes from where the cursor stands */
inline decode_establishment_reject_message(establishment_reject_message_record) {
  establishment_reject_message_at = 0;
  do
  :: establishment_reject_message_at < 8 -> establishment_reject_message_record.sending_time[establishment_reject_message_at] = wire[at]; at = at + 1; establishment_reject_message_at = establishment_reject_message_at + 1
  :: else -> break
  od;
  establishment_reject_message_at = 0;
  do
  :: establishment_reject_message_at < 8 -> establishment_reject_message_record.time_stamp[establishment_reject_message_at] = wire[at]; at = at + 1; establishment_reject_message_at = establishment_reject_message_at + 1
  :: else -> break
  od;
  establishment_reject_message_at = 0;
  do
  :: establishment_reject_message_at < 8 -> establishment_reject_message_record.request_time[establishment_reject_message_at] = wire[at]; at = at + 1; establishment_reject_message_at = establishment_reject_message_at + 1
  :: else -> break
  od;
  establishment_reject_message_at = 0;
  do
  :: establishment_reject_message_at < 2 -> establishment_reject_message_record.establishment_reject_code[establishment_reject_message_at] = wire[at]; at = at + 1; establishment_reject_message_at = establishment_reject_message_at + 1
  :: else -> break
  od;
  skip
}

/* what was read of Establishment Reject Message is what was written, byte for byte */
inline equal_establishment_reject_message(establishment_reject_message_read, establishment_reject_message_written) {
  establishment_reject_message_at = 0;
  do
  :: establishment_reject_message_at < 8 -> assert(establishment_reject_message_read.sending_time[establishment_reject_message_at] == establishment_reject_message_written.sending_time[establishment_reject_message_at]); establishment_reject_message_at = establishment_reject_message_at + 1
  :: else -> break
  od;
  establishment_reject_message_at = 0;
  do
  :: establishment_reject_message_at < 8 -> assert(establishment_reject_message_read.time_stamp[establishment_reject_message_at] == establishment_reject_message_written.time_stamp[establishment_reject_message_at]); establishment_reject_message_at = establishment_reject_message_at + 1
  :: else -> break
  od;
  establishment_reject_message_at = 0;
  do
  :: establishment_reject_message_at < 8 -> assert(establishment_reject_message_read.request_time[establishment_reject_message_at] == establishment_reject_message_written.request_time[establishment_reject_message_at]); establishment_reject_message_at = establishment_reject_message_at + 1
  :: else -> break
  od;
  establishment_reject_message_at = 0;
  do
  :: establishment_reject_message_at < 2 -> assert(establishment_reject_message_read.establishment_reject_code[establishment_reject_message_at] == establishment_reject_message_written.establishment_reject_code[establishment_reject_message_at]); establishment_reject_message_at = establishment_reject_message_at + 1
  :: else -> break
  od;
  skip
}

/* ---- Change Password Ack Message: 32 bytes ----------------------------------- */

/* ChangePasswordAckMessage */
typedef ChangePasswordAckMessage {
  byte sending_time[8];
  byte time_stamp[8];
  byte request_time[8];
  byte password[8]
};

int change_password_ack_message_at;

/* every byte of Change Password Ack Message set to one value */
inline fill_change_password_ack_message(change_password_ack_message_record, change_password_ack_message_value) {
  change_password_ack_message_at = 0;
  do
  :: change_password_ack_message_at < 8 -> change_password_ack_message_record.sending_time[change_password_ack_message_at] = change_password_ack_message_value; change_password_ack_message_at = change_password_ack_message_at + 1
  :: else -> break
  od;
  change_password_ack_message_at = 0;
  do
  :: change_password_ack_message_at < 8 -> change_password_ack_message_record.time_stamp[change_password_ack_message_at] = change_password_ack_message_value; change_password_ack_message_at = change_password_ack_message_at + 1
  :: else -> break
  od;
  change_password_ack_message_at = 0;
  do
  :: change_password_ack_message_at < 8 -> change_password_ack_message_record.request_time[change_password_ack_message_at] = change_password_ack_message_value; change_password_ack_message_at = change_password_ack_message_at + 1
  :: else -> break
  od;
  change_password_ack_message_at = 0;
  do
  :: change_password_ack_message_at < 8 -> change_password_ack_message_record.password[change_password_ack_message_at] = change_password_ack_message_value; change_password_ack_message_at = change_password_ack_message_at + 1
  :: else -> break
  od;
  skip
}

/* each byte of Change Password Ack Message set to where it lies, so a field read out of place says so */
inline ramp_change_password_ack_message(change_password_ack_message_record, change_password_ack_message_base) {
  change_password_ack_message_at = 0;
  do
  :: change_password_ack_message_at < 8 -> change_password_ack_message_record.sending_time[change_password_ack_message_at] = (change_password_ack_message_base + 0 + change_password_ack_message_at + 1) % 256; change_password_ack_message_at = change_password_ack_message_at + 1
  :: else -> break
  od;
  change_password_ack_message_at = 0;
  do
  :: change_password_ack_message_at < 8 -> change_password_ack_message_record.time_stamp[change_password_ack_message_at] = (change_password_ack_message_base + 8 + change_password_ack_message_at + 1) % 256; change_password_ack_message_at = change_password_ack_message_at + 1
  :: else -> break
  od;
  change_password_ack_message_at = 0;
  do
  :: change_password_ack_message_at < 8 -> change_password_ack_message_record.request_time[change_password_ack_message_at] = (change_password_ack_message_base + 16 + change_password_ack_message_at + 1) % 256; change_password_ack_message_at = change_password_ack_message_at + 1
  :: else -> break
  od;
  change_password_ack_message_at = 0;
  do
  :: change_password_ack_message_at < 8 -> change_password_ack_message_record.password[change_password_ack_message_at] = (change_password_ack_message_base + 24 + change_password_ack_message_at + 1) % 256; change_password_ack_message_at = change_password_ack_message_at + 1
  :: else -> break
  od;
  skip
}

/* Change Password Ack Message to the wire, 32 bytes from where the cursor stands */
inline encode_change_password_ack_message(change_password_ack_message_record) {
  change_password_ack_message_at = 0;
  do
  :: change_password_ack_message_at < 8 -> wire[at] = change_password_ack_message_record.sending_time[change_password_ack_message_at]; at = at + 1; change_password_ack_message_at = change_password_ack_message_at + 1
  :: else -> break
  od;
  change_password_ack_message_at = 0;
  do
  :: change_password_ack_message_at < 8 -> wire[at] = change_password_ack_message_record.time_stamp[change_password_ack_message_at]; at = at + 1; change_password_ack_message_at = change_password_ack_message_at + 1
  :: else -> break
  od;
  change_password_ack_message_at = 0;
  do
  :: change_password_ack_message_at < 8 -> wire[at] = change_password_ack_message_record.request_time[change_password_ack_message_at]; at = at + 1; change_password_ack_message_at = change_password_ack_message_at + 1
  :: else -> break
  od;
  change_password_ack_message_at = 0;
  do
  :: change_password_ack_message_at < 8 -> wire[at] = change_password_ack_message_record.password[change_password_ack_message_at]; at = at + 1; change_password_ack_message_at = change_password_ack_message_at + 1
  :: else -> break
  od;
  skip
}

/* Change Password Ack Message off the wire, 32 bytes from where the cursor stands */
inline decode_change_password_ack_message(change_password_ack_message_record) {
  change_password_ack_message_at = 0;
  do
  :: change_password_ack_message_at < 8 -> change_password_ack_message_record.sending_time[change_password_ack_message_at] = wire[at]; at = at + 1; change_password_ack_message_at = change_password_ack_message_at + 1
  :: else -> break
  od;
  change_password_ack_message_at = 0;
  do
  :: change_password_ack_message_at < 8 -> change_password_ack_message_record.time_stamp[change_password_ack_message_at] = wire[at]; at = at + 1; change_password_ack_message_at = change_password_ack_message_at + 1
  :: else -> break
  od;
  change_password_ack_message_at = 0;
  do
  :: change_password_ack_message_at < 8 -> change_password_ack_message_record.request_time[change_password_ack_message_at] = wire[at]; at = at + 1; change_password_ack_message_at = change_password_ack_message_at + 1
  :: else -> break
  od;
  change_password_ack_message_at = 0;
  do
  :: change_password_ack_message_at < 8 -> change_password_ack_message_record.password[change_password_ack_message_at] = wire[at]; at = at + 1; change_password_ack_message_at = change_password_ack_message_at + 1
  :: else -> break
  od;
  skip
}

/* what was read of Change Password Ack Message is what was written, byte for byte */
inline equal_change_password_ack_message(change_password_ack_message_read, change_password_ack_message_written) {
  change_password_ack_message_at = 0;
  do
  :: change_password_ack_message_at < 8 -> assert(change_password_ack_message_read.sending_time[change_password_ack_message_at] == change_password_ack_message_written.sending_time[change_password_ack_message_at]); change_password_ack_message_at = change_password_ack_message_at + 1
  :: else -> break
  od;
  change_password_ack_message_at = 0;
  do
  :: change_password_ack_message_at < 8 -> assert(change_password_ack_message_read.time_stamp[change_password_ack_message_at] == change_password_ack_message_written.time_stamp[change_password_ack_message_at]); change_password_ack_message_at = change_password_ack_message_at + 1
  :: else -> break
  od;
  change_password_ack_message_at = 0;
  do
  :: change_password_ack_message_at < 8 -> assert(change_password_ack_message_read.request_time[change_password_ack_message_at] == change_password_ack_message_written.request_time[change_password_ack_message_at]); change_password_ack_message_at = change_password_ack_message_at + 1
  :: else -> break
  od;
  change_password_ack_message_at = 0;
  do
  :: change_password_ack_message_at < 8 -> assert(change_password_ack_message_read.password[change_password_ack_message_at] == change_password_ack_message_written.password[change_password_ack_message_at]); change_password_ack_message_at = change_password_ack_message_at + 1
  :: else -> break
  od;
  skip
}

/* ---- Change Password Reject Message: 26 bytes -------------------------------- */

/* ChangePasswordRejectMessage */
typedef ChangePasswordRejectMessage {
  byte sending_time[8];
  byte time_stamp[8];
  byte request_time[8];
  byte rej_reason[2]
};

int change_password_reject_message_at;

/* every byte of Change Password Reject Message set to one value */
inline fill_change_password_reject_message(change_password_reject_message_record, change_password_reject_message_value) {
  change_password_reject_message_at = 0;
  do
  :: change_password_reject_message_at < 8 -> change_password_reject_message_record.sending_time[change_password_reject_message_at] = change_password_reject_message_value; change_password_reject_message_at = change_password_reject_message_at + 1
  :: else -> break
  od;
  change_password_reject_message_at = 0;
  do
  :: change_password_reject_message_at < 8 -> change_password_reject_message_record.time_stamp[change_password_reject_message_at] = change_password_reject_message_value; change_password_reject_message_at = change_password_reject_message_at + 1
  :: else -> break
  od;
  change_password_reject_message_at = 0;
  do
  :: change_password_reject_message_at < 8 -> change_password_reject_message_record.request_time[change_password_reject_message_at] = change_password_reject_message_value; change_password_reject_message_at = change_password_reject_message_at + 1
  :: else -> break
  od;
  change_password_reject_message_at = 0;
  do
  :: change_password_reject_message_at < 2 -> change_password_reject_message_record.rej_reason[change_password_reject_message_at] = change_password_reject_message_value; change_password_reject_message_at = change_password_reject_message_at + 1
  :: else -> break
  od;
  skip
}

/* each byte of Change Password Reject Message set to where it lies, so a field read out of place says so */
inline ramp_change_password_reject_message(change_password_reject_message_record, change_password_reject_message_base) {
  change_password_reject_message_at = 0;
  do
  :: change_password_reject_message_at < 8 -> change_password_reject_message_record.sending_time[change_password_reject_message_at] = (change_password_reject_message_base + 0 + change_password_reject_message_at + 1) % 256; change_password_reject_message_at = change_password_reject_message_at + 1
  :: else -> break
  od;
  change_password_reject_message_at = 0;
  do
  :: change_password_reject_message_at < 8 -> change_password_reject_message_record.time_stamp[change_password_reject_message_at] = (change_password_reject_message_base + 8 + change_password_reject_message_at + 1) % 256; change_password_reject_message_at = change_password_reject_message_at + 1
  :: else -> break
  od;
  change_password_reject_message_at = 0;
  do
  :: change_password_reject_message_at < 8 -> change_password_reject_message_record.request_time[change_password_reject_message_at] = (change_password_reject_message_base + 16 + change_password_reject_message_at + 1) % 256; change_password_reject_message_at = change_password_reject_message_at + 1
  :: else -> break
  od;
  change_password_reject_message_at = 0;
  do
  :: change_password_reject_message_at < 2 -> change_password_reject_message_record.rej_reason[change_password_reject_message_at] = (change_password_reject_message_base + 24 + change_password_reject_message_at + 1) % 256; change_password_reject_message_at = change_password_reject_message_at + 1
  :: else -> break
  od;
  skip
}

/* Change Password Reject Message to the wire, 26 bytes from where the cursor stands */
inline encode_change_password_reject_message(change_password_reject_message_record) {
  change_password_reject_message_at = 0;
  do
  :: change_password_reject_message_at < 8 -> wire[at] = change_password_reject_message_record.sending_time[change_password_reject_message_at]; at = at + 1; change_password_reject_message_at = change_password_reject_message_at + 1
  :: else -> break
  od;
  change_password_reject_message_at = 0;
  do
  :: change_password_reject_message_at < 8 -> wire[at] = change_password_reject_message_record.time_stamp[change_password_reject_message_at]; at = at + 1; change_password_reject_message_at = change_password_reject_message_at + 1
  :: else -> break
  od;
  change_password_reject_message_at = 0;
  do
  :: change_password_reject_message_at < 8 -> wire[at] = change_password_reject_message_record.request_time[change_password_reject_message_at]; at = at + 1; change_password_reject_message_at = change_password_reject_message_at + 1
  :: else -> break
  od;
  change_password_reject_message_at = 0;
  do
  :: change_password_reject_message_at < 2 -> wire[at] = change_password_reject_message_record.rej_reason[change_password_reject_message_at]; at = at + 1; change_password_reject_message_at = change_password_reject_message_at + 1
  :: else -> break
  od;
  skip
}

/* Change Password Reject Message off the wire, 26 bytes from where the cursor stands */
inline decode_change_password_reject_message(change_password_reject_message_record) {
  change_password_reject_message_at = 0;
  do
  :: change_password_reject_message_at < 8 -> change_password_reject_message_record.sending_time[change_password_reject_message_at] = wire[at]; at = at + 1; change_password_reject_message_at = change_password_reject_message_at + 1
  :: else -> break
  od;
  change_password_reject_message_at = 0;
  do
  :: change_password_reject_message_at < 8 -> change_password_reject_message_record.time_stamp[change_password_reject_message_at] = wire[at]; at = at + 1; change_password_reject_message_at = change_password_reject_message_at + 1
  :: else -> break
  od;
  change_password_reject_message_at = 0;
  do
  :: change_password_reject_message_at < 8 -> change_password_reject_message_record.request_time[change_password_reject_message_at] = wire[at]; at = at + 1; change_password_reject_message_at = change_password_reject_message_at + 1
  :: else -> break
  od;
  change_password_reject_message_at = 0;
  do
  :: change_password_reject_message_at < 2 -> change_password_reject_message_record.rej_reason[change_password_reject_message_at] = wire[at]; at = at + 1; change_password_reject_message_at = change_password_reject_message_at + 1
  :: else -> break
  od;
  skip
}

/* what was read of Change Password Reject Message is what was written, byte for byte */
inline equal_change_password_reject_message(change_password_reject_message_read, change_password_reject_message_written) {
  change_password_reject_message_at = 0;
  do
  :: change_password_reject_message_at < 8 -> assert(change_password_reject_message_read.sending_time[change_password_reject_message_at] == change_password_reject_message_written.sending_time[change_password_reject_message_at]); change_password_reject_message_at = change_password_reject_message_at + 1
  :: else -> break
  od;
  change_password_reject_message_at = 0;
  do
  :: change_password_reject_message_at < 8 -> assert(change_password_reject_message_read.time_stamp[change_password_reject_message_at] == change_password_reject_message_written.time_stamp[change_password_reject_message_at]); change_password_reject_message_at = change_password_reject_message_at + 1
  :: else -> break
  od;
  change_password_reject_message_at = 0;
  do
  :: change_password_reject_message_at < 8 -> assert(change_password_reject_message_read.request_time[change_password_reject_message_at] == change_password_reject_message_written.request_time[change_password_reject_message_at]); change_password_reject_message_at = change_password_reject_message_at + 1
  :: else -> break
  od;
  change_password_reject_message_at = 0;
  do
  :: change_password_reject_message_at < 2 -> assert(change_password_reject_message_read.rej_reason[change_password_reject_message_at] == change_password_reject_message_written.rej_reason[change_password_reject_message_at]); change_password_reject_message_at = change_password_reject_message_at + 1
  :: else -> break
  od;
  skip
}

/* ---- Business Message Reject Message: 38 bytes ------------------------------- */

/* BusinessMessageRejectMessage */
typedef BusinessMessageRejectMessage {
  byte sending_time[8];
  byte time_stamp[8];
  byte request_time[8];
  byte cl_ord_id[8];
  byte msg_seq_num[4];
  byte ord_rej_reason[2]
};

int business_message_reject_message_at;

/* every byte of Business Message Reject Message set to one value */
inline fill_business_message_reject_message(business_message_reject_message_record, business_message_reject_message_value) {
  business_message_reject_message_at = 0;
  do
  :: business_message_reject_message_at < 8 -> business_message_reject_message_record.sending_time[business_message_reject_message_at] = business_message_reject_message_value; business_message_reject_message_at = business_message_reject_message_at + 1
  :: else -> break
  od;
  business_message_reject_message_at = 0;
  do
  :: business_message_reject_message_at < 8 -> business_message_reject_message_record.time_stamp[business_message_reject_message_at] = business_message_reject_message_value; business_message_reject_message_at = business_message_reject_message_at + 1
  :: else -> break
  od;
  business_message_reject_message_at = 0;
  do
  :: business_message_reject_message_at < 8 -> business_message_reject_message_record.request_time[business_message_reject_message_at] = business_message_reject_message_value; business_message_reject_message_at = business_message_reject_message_at + 1
  :: else -> break
  od;
  business_message_reject_message_at = 0;
  do
  :: business_message_reject_message_at < 8 -> business_message_reject_message_record.cl_ord_id[business_message_reject_message_at] = business_message_reject_message_value; business_message_reject_message_at = business_message_reject_message_at + 1
  :: else -> break
  od;
  business_message_reject_message_at = 0;
  do
  :: business_message_reject_message_at < 4 -> business_message_reject_message_record.msg_seq_num[business_message_reject_message_at] = business_message_reject_message_value; business_message_reject_message_at = business_message_reject_message_at + 1
  :: else -> break
  od;
  business_message_reject_message_at = 0;
  do
  :: business_message_reject_message_at < 2 -> business_message_reject_message_record.ord_rej_reason[business_message_reject_message_at] = business_message_reject_message_value; business_message_reject_message_at = business_message_reject_message_at + 1
  :: else -> break
  od;
  skip
}

/* each byte of Business Message Reject Message set to where it lies, so a field read out of place says so */
inline ramp_business_message_reject_message(business_message_reject_message_record, business_message_reject_message_base) {
  business_message_reject_message_at = 0;
  do
  :: business_message_reject_message_at < 8 -> business_message_reject_message_record.sending_time[business_message_reject_message_at] = (business_message_reject_message_base + 0 + business_message_reject_message_at + 1) % 256; business_message_reject_message_at = business_message_reject_message_at + 1
  :: else -> break
  od;
  business_message_reject_message_at = 0;
  do
  :: business_message_reject_message_at < 8 -> business_message_reject_message_record.time_stamp[business_message_reject_message_at] = (business_message_reject_message_base + 8 + business_message_reject_message_at + 1) % 256; business_message_reject_message_at = business_message_reject_message_at + 1
  :: else -> break
  od;
  business_message_reject_message_at = 0;
  do
  :: business_message_reject_message_at < 8 -> business_message_reject_message_record.request_time[business_message_reject_message_at] = (business_message_reject_message_base + 16 + business_message_reject_message_at + 1) % 256; business_message_reject_message_at = business_message_reject_message_at + 1
  :: else -> break
  od;
  business_message_reject_message_at = 0;
  do
  :: business_message_reject_message_at < 8 -> business_message_reject_message_record.cl_ord_id[business_message_reject_message_at] = (business_message_reject_message_base + 24 + business_message_reject_message_at + 1) % 256; business_message_reject_message_at = business_message_reject_message_at + 1
  :: else -> break
  od;
  business_message_reject_message_at = 0;
  do
  :: business_message_reject_message_at < 4 -> business_message_reject_message_record.msg_seq_num[business_message_reject_message_at] = (business_message_reject_message_base + 32 + business_message_reject_message_at + 1) % 256; business_message_reject_message_at = business_message_reject_message_at + 1
  :: else -> break
  od;
  business_message_reject_message_at = 0;
  do
  :: business_message_reject_message_at < 2 -> business_message_reject_message_record.ord_rej_reason[business_message_reject_message_at] = (business_message_reject_message_base + 36 + business_message_reject_message_at + 1) % 256; business_message_reject_message_at = business_message_reject_message_at + 1
  :: else -> break
  od;
  skip
}

/* Business Message Reject Message to the wire, 38 bytes from where the cursor stands */
inline encode_business_message_reject_message(business_message_reject_message_record) {
  business_message_reject_message_at = 0;
  do
  :: business_message_reject_message_at < 8 -> wire[at] = business_message_reject_message_record.sending_time[business_message_reject_message_at]; at = at + 1; business_message_reject_message_at = business_message_reject_message_at + 1
  :: else -> break
  od;
  business_message_reject_message_at = 0;
  do
  :: business_message_reject_message_at < 8 -> wire[at] = business_message_reject_message_record.time_stamp[business_message_reject_message_at]; at = at + 1; business_message_reject_message_at = business_message_reject_message_at + 1
  :: else -> break
  od;
  business_message_reject_message_at = 0;
  do
  :: business_message_reject_message_at < 8 -> wire[at] = business_message_reject_message_record.request_time[business_message_reject_message_at]; at = at + 1; business_message_reject_message_at = business_message_reject_message_at + 1
  :: else -> break
  od;
  business_message_reject_message_at = 0;
  do
  :: business_message_reject_message_at < 8 -> wire[at] = business_message_reject_message_record.cl_ord_id[business_message_reject_message_at]; at = at + 1; business_message_reject_message_at = business_message_reject_message_at + 1
  :: else -> break
  od;
  business_message_reject_message_at = 0;
  do
  :: business_message_reject_message_at < 4 -> wire[at] = business_message_reject_message_record.msg_seq_num[business_message_reject_message_at]; at = at + 1; business_message_reject_message_at = business_message_reject_message_at + 1
  :: else -> break
  od;
  business_message_reject_message_at = 0;
  do
  :: business_message_reject_message_at < 2 -> wire[at] = business_message_reject_message_record.ord_rej_reason[business_message_reject_message_at]; at = at + 1; business_message_reject_message_at = business_message_reject_message_at + 1
  :: else -> break
  od;
  skip
}

/* Business Message Reject Message off the wire, 38 bytes from where the cursor stands */
inline decode_business_message_reject_message(business_message_reject_message_record) {
  business_message_reject_message_at = 0;
  do
  :: business_message_reject_message_at < 8 -> business_message_reject_message_record.sending_time[business_message_reject_message_at] = wire[at]; at = at + 1; business_message_reject_message_at = business_message_reject_message_at + 1
  :: else -> break
  od;
  business_message_reject_message_at = 0;
  do
  :: business_message_reject_message_at < 8 -> business_message_reject_message_record.time_stamp[business_message_reject_message_at] = wire[at]; at = at + 1; business_message_reject_message_at = business_message_reject_message_at + 1
  :: else -> break
  od;
  business_message_reject_message_at = 0;
  do
  :: business_message_reject_message_at < 8 -> business_message_reject_message_record.request_time[business_message_reject_message_at] = wire[at]; at = at + 1; business_message_reject_message_at = business_message_reject_message_at + 1
  :: else -> break
  od;
  business_message_reject_message_at = 0;
  do
  :: business_message_reject_message_at < 8 -> business_message_reject_message_record.cl_ord_id[business_message_reject_message_at] = wire[at]; at = at + 1; business_message_reject_message_at = business_message_reject_message_at + 1
  :: else -> break
  od;
  business_message_reject_message_at = 0;
  do
  :: business_message_reject_message_at < 4 -> business_message_reject_message_record.msg_seq_num[business_message_reject_message_at] = wire[at]; at = at + 1; business_message_reject_message_at = business_message_reject_message_at + 1
  :: else -> break
  od;
  business_message_reject_message_at = 0;
  do
  :: business_message_reject_message_at < 2 -> business_message_reject_message_record.ord_rej_reason[business_message_reject_message_at] = wire[at]; at = at + 1; business_message_reject_message_at = business_message_reject_message_at + 1
  :: else -> break
  od;
  skip
}

/* what was read of Business Message Reject Message is what was written, byte for byte */
inline equal_business_message_reject_message(business_message_reject_message_read, business_message_reject_message_written) {
  business_message_reject_message_at = 0;
  do
  :: business_message_reject_message_at < 8 -> assert(business_message_reject_message_read.sending_time[business_message_reject_message_at] == business_message_reject_message_written.sending_time[business_message_reject_message_at]); business_message_reject_message_at = business_message_reject_message_at + 1
  :: else -> break
  od;
  business_message_reject_message_at = 0;
  do
  :: business_message_reject_message_at < 8 -> assert(business_message_reject_message_read.time_stamp[business_message_reject_message_at] == business_message_reject_message_written.time_stamp[business_message_reject_message_at]); business_message_reject_message_at = business_message_reject_message_at + 1
  :: else -> break
  od;
  business_message_reject_message_at = 0;
  do
  :: business_message_reject_message_at < 8 -> assert(business_message_reject_message_read.request_time[business_message_reject_message_at] == business_message_reject_message_written.request_time[business_message_reject_message_at]); business_message_reject_message_at = business_message_reject_message_at + 1
  :: else -> break
  od;
  business_message_reject_message_at = 0;
  do
  :: business_message_reject_message_at < 8 -> assert(business_message_reject_message_read.cl_ord_id[business_message_reject_message_at] == business_message_reject_message_written.cl_ord_id[business_message_reject_message_at]); business_message_reject_message_at = business_message_reject_message_at + 1
  :: else -> break
  od;
  business_message_reject_message_at = 0;
  do
  :: business_message_reject_message_at < 4 -> assert(business_message_reject_message_read.msg_seq_num[business_message_reject_message_at] == business_message_reject_message_written.msg_seq_num[business_message_reject_message_at]); business_message_reject_message_at = business_message_reject_message_at + 1
  :: else -> break
  od;
  business_message_reject_message_at = 0;
  do
  :: business_message_reject_message_at < 2 -> assert(business_message_reject_message_read.ord_rej_reason[business_message_reject_message_at] == business_message_reject_message_written.ord_rej_reason[business_message_reject_message_at]); business_message_reject_message_at = business_message_reject_message_at + 1
  :: else -> break
  od;
  skip
}

/* ---- Execution Report Message: 241 bytes ------------------------------------- */

/* ExecutionReportMessage */
typedef ExecutionReportMessage {
  byte sending_time[8];
  byte time_stamp[8];
  byte request_time[8];
  byte cl_ord_id[8];
  byte effective_time[8];
  byte order_id[8];
  byte orig_order_id[8];
  byte md_entry_id[8];
  byte orig_cl_ord_id[8];
  byte trd_match_id[8];
  byte price[8];
  byte order_qty[8];
  byte max_floor[8];
  byte cash_order_qty[8];
  byte last_px[8];
  byte last_qty[8];
  byte leaves_qty[8];
  byte cxl_qty[8];
  byte pre_matched_cum_qty[8];
  byte msg_seq_num[4];
  byte ord_cancel_reason;
  byte exec_type;
  byte ord_status;
  byte stipulation_value;
  byte side;
  byte ord_type;
  byte max_price_levels;
  byte time_in_force;
  byte order_restriction;
  byte trade_thru_time;
  byte liquidity_type;
  byte last_liquidity_ind;
  byte account[12];
  byte secondary_cl_ord_id[12];
  byte client_code[12];
  byte board[4];
  byte symbol[12];
  byte broker_ref[20];
  byte compliance_id
};

int execution_report_message_at;

/* every byte of Execution Report Message set to one value */
inline fill_execution_report_message(execution_report_message_record, execution_report_message_value) {
  execution_report_message_at = 0;
  do
  :: execution_report_message_at < 8 -> execution_report_message_record.sending_time[execution_report_message_at] = execution_report_message_value; execution_report_message_at = execution_report_message_at + 1
  :: else -> break
  od;
  execution_report_message_at = 0;
  do
  :: execution_report_message_at < 8 -> execution_report_message_record.time_stamp[execution_report_message_at] = execution_report_message_value; execution_report_message_at = execution_report_message_at + 1
  :: else -> break
  od;
  execution_report_message_at = 0;
  do
  :: execution_report_message_at < 8 -> execution_report_message_record.request_time[execution_report_message_at] = execution_report_message_value; execution_report_message_at = execution_report_message_at + 1
  :: else -> break
  od;
  execution_report_message_at = 0;
  do
  :: execution_report_message_at < 8 -> execution_report_message_record.cl_ord_id[execution_report_message_at] = execution_report_message_value; execution_report_message_at = execution_report_message_at + 1
  :: else -> break
  od;
  execution_report_message_at = 0;
  do
  :: execution_report_message_at < 8 -> execution_report_message_record.effective_time[execution_report_message_at] = execution_report_message_value; execution_report_message_at = execution_report_message_at + 1
  :: else -> break
  od;
  execution_report_message_at = 0;
  do
  :: execution_report_message_at < 8 -> execution_report_message_record.order_id[execution_report_message_at] = execution_report_message_value; execution_report_message_at = execution_report_message_at + 1
  :: else -> break
  od;
  execution_report_message_at = 0;
  do
  :: execution_report_message_at < 8 -> execution_report_message_record.orig_order_id[execution_report_message_at] = execution_report_message_value; execution_report_message_at = execution_report_message_at + 1
  :: else -> break
  od;
  execution_report_message_at = 0;
  do
  :: execution_report_message_at < 8 -> execution_report_message_record.md_entry_id[execution_report_message_at] = execution_report_message_value; execution_report_message_at = execution_report_message_at + 1
  :: else -> break
  od;
  execution_report_message_at = 0;
  do
  :: execution_report_message_at < 8 -> execution_report_message_record.orig_cl_ord_id[execution_report_message_at] = execution_report_message_value; execution_report_message_at = execution_report_message_at + 1
  :: else -> break
  od;
  execution_report_message_at = 0;
  do
  :: execution_report_message_at < 8 -> execution_report_message_record.trd_match_id[execution_report_message_at] = execution_report_message_value; execution_report_message_at = execution_report_message_at + 1
  :: else -> break
  od;
  execution_report_message_at = 0;
  do
  :: execution_report_message_at < 8 -> execution_report_message_record.price[execution_report_message_at] = execution_report_message_value; execution_report_message_at = execution_report_message_at + 1
  :: else -> break
  od;
  execution_report_message_at = 0;
  do
  :: execution_report_message_at < 8 -> execution_report_message_record.order_qty[execution_report_message_at] = execution_report_message_value; execution_report_message_at = execution_report_message_at + 1
  :: else -> break
  od;
  execution_report_message_at = 0;
  do
  :: execution_report_message_at < 8 -> execution_report_message_record.max_floor[execution_report_message_at] = execution_report_message_value; execution_report_message_at = execution_report_message_at + 1
  :: else -> break
  od;
  execution_report_message_at = 0;
  do
  :: execution_report_message_at < 8 -> execution_report_message_record.cash_order_qty[execution_report_message_at] = execution_report_message_value; execution_report_message_at = execution_report_message_at + 1
  :: else -> break
  od;
  execution_report_message_at = 0;
  do
  :: execution_report_message_at < 8 -> execution_report_message_record.last_px[execution_report_message_at] = execution_report_message_value; execution_report_message_at = execution_report_message_at + 1
  :: else -> break
  od;
  execution_report_message_at = 0;
  do
  :: execution_report_message_at < 8 -> execution_report_message_record.last_qty[execution_report_message_at] = execution_report_message_value; execution_report_message_at = execution_report_message_at + 1
  :: else -> break
  od;
  execution_report_message_at = 0;
  do
  :: execution_report_message_at < 8 -> execution_report_message_record.leaves_qty[execution_report_message_at] = execution_report_message_value; execution_report_message_at = execution_report_message_at + 1
  :: else -> break
  od;
  execution_report_message_at = 0;
  do
  :: execution_report_message_at < 8 -> execution_report_message_record.cxl_qty[execution_report_message_at] = execution_report_message_value; execution_report_message_at = execution_report_message_at + 1
  :: else -> break
  od;
  execution_report_message_at = 0;
  do
  :: execution_report_message_at < 8 -> execution_report_message_record.pre_matched_cum_qty[execution_report_message_at] = execution_report_message_value; execution_report_message_at = execution_report_message_at + 1
  :: else -> break
  od;
  execution_report_message_at = 0;
  do
  :: execution_report_message_at < 4 -> execution_report_message_record.msg_seq_num[execution_report_message_at] = execution_report_message_value; execution_report_message_at = execution_report_message_at + 1
  :: else -> break
  od;
  execution_report_message_record.ord_cancel_reason = execution_report_message_value;
  execution_report_message_record.exec_type = execution_report_message_value;
  execution_report_message_record.ord_status = execution_report_message_value;
  execution_report_message_record.stipulation_value = execution_report_message_value;
  execution_report_message_record.side = execution_report_message_value;
  execution_report_message_record.ord_type = execution_report_message_value;
  execution_report_message_record.max_price_levels = execution_report_message_value;
  execution_report_message_record.time_in_force = execution_report_message_value;
  execution_report_message_record.order_restriction = execution_report_message_value;
  execution_report_message_record.trade_thru_time = execution_report_message_value;
  execution_report_message_record.liquidity_type = execution_report_message_value;
  execution_report_message_record.last_liquidity_ind = execution_report_message_value;
  execution_report_message_at = 0;
  do
  :: execution_report_message_at < 12 -> execution_report_message_record.account[execution_report_message_at] = execution_report_message_value; execution_report_message_at = execution_report_message_at + 1
  :: else -> break
  od;
  execution_report_message_at = 0;
  do
  :: execution_report_message_at < 12 -> execution_report_message_record.secondary_cl_ord_id[execution_report_message_at] = execution_report_message_value; execution_report_message_at = execution_report_message_at + 1
  :: else -> break
  od;
  execution_report_message_at = 0;
  do
  :: execution_report_message_at < 12 -> execution_report_message_record.client_code[execution_report_message_at] = execution_report_message_value; execution_report_message_at = execution_report_message_at + 1
  :: else -> break
  od;
  execution_report_message_at = 0;
  do
  :: execution_report_message_at < 4 -> execution_report_message_record.board[execution_report_message_at] = execution_report_message_value; execution_report_message_at = execution_report_message_at + 1
  :: else -> break
  od;
  execution_report_message_at = 0;
  do
  :: execution_report_message_at < 12 -> execution_report_message_record.symbol[execution_report_message_at] = execution_report_message_value; execution_report_message_at = execution_report_message_at + 1
  :: else -> break
  od;
  execution_report_message_at = 0;
  do
  :: execution_report_message_at < 20 -> execution_report_message_record.broker_ref[execution_report_message_at] = execution_report_message_value; execution_report_message_at = execution_report_message_at + 1
  :: else -> break
  od;
  execution_report_message_record.compliance_id = execution_report_message_value;
  skip
}

/* each byte of Execution Report Message set to where it lies, so a field read out of place says so */
inline ramp_execution_report_message(execution_report_message_record, execution_report_message_base) {
  execution_report_message_at = 0;
  do
  :: execution_report_message_at < 8 -> execution_report_message_record.sending_time[execution_report_message_at] = (execution_report_message_base + 0 + execution_report_message_at + 1) % 256; execution_report_message_at = execution_report_message_at + 1
  :: else -> break
  od;
  execution_report_message_at = 0;
  do
  :: execution_report_message_at < 8 -> execution_report_message_record.time_stamp[execution_report_message_at] = (execution_report_message_base + 8 + execution_report_message_at + 1) % 256; execution_report_message_at = execution_report_message_at + 1
  :: else -> break
  od;
  execution_report_message_at = 0;
  do
  :: execution_report_message_at < 8 -> execution_report_message_record.request_time[execution_report_message_at] = (execution_report_message_base + 16 + execution_report_message_at + 1) % 256; execution_report_message_at = execution_report_message_at + 1
  :: else -> break
  od;
  execution_report_message_at = 0;
  do
  :: execution_report_message_at < 8 -> execution_report_message_record.cl_ord_id[execution_report_message_at] = (execution_report_message_base + 24 + execution_report_message_at + 1) % 256; execution_report_message_at = execution_report_message_at + 1
  :: else -> break
  od;
  execution_report_message_at = 0;
  do
  :: execution_report_message_at < 8 -> execution_report_message_record.effective_time[execution_report_message_at] = (execution_report_message_base + 32 + execution_report_message_at + 1) % 256; execution_report_message_at = execution_report_message_at + 1
  :: else -> break
  od;
  execution_report_message_at = 0;
  do
  :: execution_report_message_at < 8 -> execution_report_message_record.order_id[execution_report_message_at] = (execution_report_message_base + 40 + execution_report_message_at + 1) % 256; execution_report_message_at = execution_report_message_at + 1
  :: else -> break
  od;
  execution_report_message_at = 0;
  do
  :: execution_report_message_at < 8 -> execution_report_message_record.orig_order_id[execution_report_message_at] = (execution_report_message_base + 48 + execution_report_message_at + 1) % 256; execution_report_message_at = execution_report_message_at + 1
  :: else -> break
  od;
  execution_report_message_at = 0;
  do
  :: execution_report_message_at < 8 -> execution_report_message_record.md_entry_id[execution_report_message_at] = (execution_report_message_base + 56 + execution_report_message_at + 1) % 256; execution_report_message_at = execution_report_message_at + 1
  :: else -> break
  od;
  execution_report_message_at = 0;
  do
  :: execution_report_message_at < 8 -> execution_report_message_record.orig_cl_ord_id[execution_report_message_at] = (execution_report_message_base + 64 + execution_report_message_at + 1) % 256; execution_report_message_at = execution_report_message_at + 1
  :: else -> break
  od;
  execution_report_message_at = 0;
  do
  :: execution_report_message_at < 8 -> execution_report_message_record.trd_match_id[execution_report_message_at] = (execution_report_message_base + 72 + execution_report_message_at + 1) % 256; execution_report_message_at = execution_report_message_at + 1
  :: else -> break
  od;
  execution_report_message_at = 0;
  do
  :: execution_report_message_at < 8 -> execution_report_message_record.price[execution_report_message_at] = (execution_report_message_base + 80 + execution_report_message_at + 1) % 256; execution_report_message_at = execution_report_message_at + 1
  :: else -> break
  od;
  execution_report_message_at = 0;
  do
  :: execution_report_message_at < 8 -> execution_report_message_record.order_qty[execution_report_message_at] = (execution_report_message_base + 88 + execution_report_message_at + 1) % 256; execution_report_message_at = execution_report_message_at + 1
  :: else -> break
  od;
  execution_report_message_at = 0;
  do
  :: execution_report_message_at < 8 -> execution_report_message_record.max_floor[execution_report_message_at] = (execution_report_message_base + 96 + execution_report_message_at + 1) % 256; execution_report_message_at = execution_report_message_at + 1
  :: else -> break
  od;
  execution_report_message_at = 0;
  do
  :: execution_report_message_at < 8 -> execution_report_message_record.cash_order_qty[execution_report_message_at] = (execution_report_message_base + 104 + execution_report_message_at + 1) % 256; execution_report_message_at = execution_report_message_at + 1
  :: else -> break
  od;
  execution_report_message_at = 0;
  do
  :: execution_report_message_at < 8 -> execution_report_message_record.last_px[execution_report_message_at] = (execution_report_message_base + 112 + execution_report_message_at + 1) % 256; execution_report_message_at = execution_report_message_at + 1
  :: else -> break
  od;
  execution_report_message_at = 0;
  do
  :: execution_report_message_at < 8 -> execution_report_message_record.last_qty[execution_report_message_at] = (execution_report_message_base + 120 + execution_report_message_at + 1) % 256; execution_report_message_at = execution_report_message_at + 1
  :: else -> break
  od;
  execution_report_message_at = 0;
  do
  :: execution_report_message_at < 8 -> execution_report_message_record.leaves_qty[execution_report_message_at] = (execution_report_message_base + 128 + execution_report_message_at + 1) % 256; execution_report_message_at = execution_report_message_at + 1
  :: else -> break
  od;
  execution_report_message_at = 0;
  do
  :: execution_report_message_at < 8 -> execution_report_message_record.cxl_qty[execution_report_message_at] = (execution_report_message_base + 136 + execution_report_message_at + 1) % 256; execution_report_message_at = execution_report_message_at + 1
  :: else -> break
  od;
  execution_report_message_at = 0;
  do
  :: execution_report_message_at < 8 -> execution_report_message_record.pre_matched_cum_qty[execution_report_message_at] = (execution_report_message_base + 144 + execution_report_message_at + 1) % 256; execution_report_message_at = execution_report_message_at + 1
  :: else -> break
  od;
  execution_report_message_at = 0;
  do
  :: execution_report_message_at < 4 -> execution_report_message_record.msg_seq_num[execution_report_message_at] = (execution_report_message_base + 152 + execution_report_message_at + 1) % 256; execution_report_message_at = execution_report_message_at + 1
  :: else -> break
  od;
  execution_report_message_record.ord_cancel_reason = (execution_report_message_base + 156 + 1) % 256;
  execution_report_message_record.exec_type = (execution_report_message_base + 157 + 1) % 256;
  execution_report_message_record.ord_status = (execution_report_message_base + 158 + 1) % 256;
  execution_report_message_record.stipulation_value = (execution_report_message_base + 159 + 1) % 256;
  execution_report_message_record.side = (execution_report_message_base + 160 + 1) % 256;
  execution_report_message_record.ord_type = (execution_report_message_base + 161 + 1) % 256;
  execution_report_message_record.max_price_levels = (execution_report_message_base + 162 + 1) % 256;
  execution_report_message_record.time_in_force = (execution_report_message_base + 163 + 1) % 256;
  execution_report_message_record.order_restriction = (execution_report_message_base + 164 + 1) % 256;
  execution_report_message_record.trade_thru_time = (execution_report_message_base + 165 + 1) % 256;
  execution_report_message_record.liquidity_type = (execution_report_message_base + 166 + 1) % 256;
  execution_report_message_record.last_liquidity_ind = (execution_report_message_base + 167 + 1) % 256;
  execution_report_message_at = 0;
  do
  :: execution_report_message_at < 12 -> execution_report_message_record.account[execution_report_message_at] = (execution_report_message_base + 168 + execution_report_message_at + 1) % 256; execution_report_message_at = execution_report_message_at + 1
  :: else -> break
  od;
  execution_report_message_at = 0;
  do
  :: execution_report_message_at < 12 -> execution_report_message_record.secondary_cl_ord_id[execution_report_message_at] = (execution_report_message_base + 180 + execution_report_message_at + 1) % 256; execution_report_message_at = execution_report_message_at + 1
  :: else -> break
  od;
  execution_report_message_at = 0;
  do
  :: execution_report_message_at < 12 -> execution_report_message_record.client_code[execution_report_message_at] = (execution_report_message_base + 192 + execution_report_message_at + 1) % 256; execution_report_message_at = execution_report_message_at + 1
  :: else -> break
  od;
  execution_report_message_at = 0;
  do
  :: execution_report_message_at < 4 -> execution_report_message_record.board[execution_report_message_at] = (execution_report_message_base + 204 + execution_report_message_at + 1) % 256; execution_report_message_at = execution_report_message_at + 1
  :: else -> break
  od;
  execution_report_message_at = 0;
  do
  :: execution_report_message_at < 12 -> execution_report_message_record.symbol[execution_report_message_at] = (execution_report_message_base + 208 + execution_report_message_at + 1) % 256; execution_report_message_at = execution_report_message_at + 1
  :: else -> break
  od;
  execution_report_message_at = 0;
  do
  :: execution_report_message_at < 20 -> execution_report_message_record.broker_ref[execution_report_message_at] = (execution_report_message_base + 220 + execution_report_message_at + 1) % 256; execution_report_message_at = execution_report_message_at + 1
  :: else -> break
  od;
  execution_report_message_record.compliance_id = (execution_report_message_base + 240 + 1) % 256;
  skip
}

/* Execution Report Message to the wire, 241 bytes from where the cursor stands */
inline encode_execution_report_message(execution_report_message_record) {
  execution_report_message_at = 0;
  do
  :: execution_report_message_at < 8 -> wire[at] = execution_report_message_record.sending_time[execution_report_message_at]; at = at + 1; execution_report_message_at = execution_report_message_at + 1
  :: else -> break
  od;
  execution_report_message_at = 0;
  do
  :: execution_report_message_at < 8 -> wire[at] = execution_report_message_record.time_stamp[execution_report_message_at]; at = at + 1; execution_report_message_at = execution_report_message_at + 1
  :: else -> break
  od;
  execution_report_message_at = 0;
  do
  :: execution_report_message_at < 8 -> wire[at] = execution_report_message_record.request_time[execution_report_message_at]; at = at + 1; execution_report_message_at = execution_report_message_at + 1
  :: else -> break
  od;
  execution_report_message_at = 0;
  do
  :: execution_report_message_at < 8 -> wire[at] = execution_report_message_record.cl_ord_id[execution_report_message_at]; at = at + 1; execution_report_message_at = execution_report_message_at + 1
  :: else -> break
  od;
  execution_report_message_at = 0;
  do
  :: execution_report_message_at < 8 -> wire[at] = execution_report_message_record.effective_time[execution_report_message_at]; at = at + 1; execution_report_message_at = execution_report_message_at + 1
  :: else -> break
  od;
  execution_report_message_at = 0;
  do
  :: execution_report_message_at < 8 -> wire[at] = execution_report_message_record.order_id[execution_report_message_at]; at = at + 1; execution_report_message_at = execution_report_message_at + 1
  :: else -> break
  od;
  execution_report_message_at = 0;
  do
  :: execution_report_message_at < 8 -> wire[at] = execution_report_message_record.orig_order_id[execution_report_message_at]; at = at + 1; execution_report_message_at = execution_report_message_at + 1
  :: else -> break
  od;
  execution_report_message_at = 0;
  do
  :: execution_report_message_at < 8 -> wire[at] = execution_report_message_record.md_entry_id[execution_report_message_at]; at = at + 1; execution_report_message_at = execution_report_message_at + 1
  :: else -> break
  od;
  execution_report_message_at = 0;
  do
  :: execution_report_message_at < 8 -> wire[at] = execution_report_message_record.orig_cl_ord_id[execution_report_message_at]; at = at + 1; execution_report_message_at = execution_report_message_at + 1
  :: else -> break
  od;
  execution_report_message_at = 0;
  do
  :: execution_report_message_at < 8 -> wire[at] = execution_report_message_record.trd_match_id[execution_report_message_at]; at = at + 1; execution_report_message_at = execution_report_message_at + 1
  :: else -> break
  od;
  execution_report_message_at = 0;
  do
  :: execution_report_message_at < 8 -> wire[at] = execution_report_message_record.price[execution_report_message_at]; at = at + 1; execution_report_message_at = execution_report_message_at + 1
  :: else -> break
  od;
  execution_report_message_at = 0;
  do
  :: execution_report_message_at < 8 -> wire[at] = execution_report_message_record.order_qty[execution_report_message_at]; at = at + 1; execution_report_message_at = execution_report_message_at + 1
  :: else -> break
  od;
  execution_report_message_at = 0;
  do
  :: execution_report_message_at < 8 -> wire[at] = execution_report_message_record.max_floor[execution_report_message_at]; at = at + 1; execution_report_message_at = execution_report_message_at + 1
  :: else -> break
  od;
  execution_report_message_at = 0;
  do
  :: execution_report_message_at < 8 -> wire[at] = execution_report_message_record.cash_order_qty[execution_report_message_at]; at = at + 1; execution_report_message_at = execution_report_message_at + 1
  :: else -> break
  od;
  execution_report_message_at = 0;
  do
  :: execution_report_message_at < 8 -> wire[at] = execution_report_message_record.last_px[execution_report_message_at]; at = at + 1; execution_report_message_at = execution_report_message_at + 1
  :: else -> break
  od;
  execution_report_message_at = 0;
  do
  :: execution_report_message_at < 8 -> wire[at] = execution_report_message_record.last_qty[execution_report_message_at]; at = at + 1; execution_report_message_at = execution_report_message_at + 1
  :: else -> break
  od;
  execution_report_message_at = 0;
  do
  :: execution_report_message_at < 8 -> wire[at] = execution_report_message_record.leaves_qty[execution_report_message_at]; at = at + 1; execution_report_message_at = execution_report_message_at + 1
  :: else -> break
  od;
  execution_report_message_at = 0;
  do
  :: execution_report_message_at < 8 -> wire[at] = execution_report_message_record.cxl_qty[execution_report_message_at]; at = at + 1; execution_report_message_at = execution_report_message_at + 1
  :: else -> break
  od;
  execution_report_message_at = 0;
  do
  :: execution_report_message_at < 8 -> wire[at] = execution_report_message_record.pre_matched_cum_qty[execution_report_message_at]; at = at + 1; execution_report_message_at = execution_report_message_at + 1
  :: else -> break
  od;
  execution_report_message_at = 0;
  do
  :: execution_report_message_at < 4 -> wire[at] = execution_report_message_record.msg_seq_num[execution_report_message_at]; at = at + 1; execution_report_message_at = execution_report_message_at + 1
  :: else -> break
  od;
  wire[at] = execution_report_message_record.ord_cancel_reason; at = at + 1;
  wire[at] = execution_report_message_record.exec_type; at = at + 1;
  wire[at] = execution_report_message_record.ord_status; at = at + 1;
  wire[at] = execution_report_message_record.stipulation_value; at = at + 1;
  wire[at] = execution_report_message_record.side; at = at + 1;
  wire[at] = execution_report_message_record.ord_type; at = at + 1;
  wire[at] = execution_report_message_record.max_price_levels; at = at + 1;
  wire[at] = execution_report_message_record.time_in_force; at = at + 1;
  wire[at] = execution_report_message_record.order_restriction; at = at + 1;
  wire[at] = execution_report_message_record.trade_thru_time; at = at + 1;
  wire[at] = execution_report_message_record.liquidity_type; at = at + 1;
  wire[at] = execution_report_message_record.last_liquidity_ind; at = at + 1;
  execution_report_message_at = 0;
  do
  :: execution_report_message_at < 12 -> wire[at] = execution_report_message_record.account[execution_report_message_at]; at = at + 1; execution_report_message_at = execution_report_message_at + 1
  :: else -> break
  od;
  execution_report_message_at = 0;
  do
  :: execution_report_message_at < 12 -> wire[at] = execution_report_message_record.secondary_cl_ord_id[execution_report_message_at]; at = at + 1; execution_report_message_at = execution_report_message_at + 1
  :: else -> break
  od;
  execution_report_message_at = 0;
  do
  :: execution_report_message_at < 12 -> wire[at] = execution_report_message_record.client_code[execution_report_message_at]; at = at + 1; execution_report_message_at = execution_report_message_at + 1
  :: else -> break
  od;
  execution_report_message_at = 0;
  do
  :: execution_report_message_at < 4 -> wire[at] = execution_report_message_record.board[execution_report_message_at]; at = at + 1; execution_report_message_at = execution_report_message_at + 1
  :: else -> break
  od;
  execution_report_message_at = 0;
  do
  :: execution_report_message_at < 12 -> wire[at] = execution_report_message_record.symbol[execution_report_message_at]; at = at + 1; execution_report_message_at = execution_report_message_at + 1
  :: else -> break
  od;
  execution_report_message_at = 0;
  do
  :: execution_report_message_at < 20 -> wire[at] = execution_report_message_record.broker_ref[execution_report_message_at]; at = at + 1; execution_report_message_at = execution_report_message_at + 1
  :: else -> break
  od;
  wire[at] = execution_report_message_record.compliance_id; at = at + 1;
  skip
}

/* Execution Report Message off the wire, 241 bytes from where the cursor stands */
inline decode_execution_report_message(execution_report_message_record) {
  execution_report_message_at = 0;
  do
  :: execution_report_message_at < 8 -> execution_report_message_record.sending_time[execution_report_message_at] = wire[at]; at = at + 1; execution_report_message_at = execution_report_message_at + 1
  :: else -> break
  od;
  execution_report_message_at = 0;
  do
  :: execution_report_message_at < 8 -> execution_report_message_record.time_stamp[execution_report_message_at] = wire[at]; at = at + 1; execution_report_message_at = execution_report_message_at + 1
  :: else -> break
  od;
  execution_report_message_at = 0;
  do
  :: execution_report_message_at < 8 -> execution_report_message_record.request_time[execution_report_message_at] = wire[at]; at = at + 1; execution_report_message_at = execution_report_message_at + 1
  :: else -> break
  od;
  execution_report_message_at = 0;
  do
  :: execution_report_message_at < 8 -> execution_report_message_record.cl_ord_id[execution_report_message_at] = wire[at]; at = at + 1; execution_report_message_at = execution_report_message_at + 1
  :: else -> break
  od;
  execution_report_message_at = 0;
  do
  :: execution_report_message_at < 8 -> execution_report_message_record.effective_time[execution_report_message_at] = wire[at]; at = at + 1; execution_report_message_at = execution_report_message_at + 1
  :: else -> break
  od;
  execution_report_message_at = 0;
  do
  :: execution_report_message_at < 8 -> execution_report_message_record.order_id[execution_report_message_at] = wire[at]; at = at + 1; execution_report_message_at = execution_report_message_at + 1
  :: else -> break
  od;
  execution_report_message_at = 0;
  do
  :: execution_report_message_at < 8 -> execution_report_message_record.orig_order_id[execution_report_message_at] = wire[at]; at = at + 1; execution_report_message_at = execution_report_message_at + 1
  :: else -> break
  od;
  execution_report_message_at = 0;
  do
  :: execution_report_message_at < 8 -> execution_report_message_record.md_entry_id[execution_report_message_at] = wire[at]; at = at + 1; execution_report_message_at = execution_report_message_at + 1
  :: else -> break
  od;
  execution_report_message_at = 0;
  do
  :: execution_report_message_at < 8 -> execution_report_message_record.orig_cl_ord_id[execution_report_message_at] = wire[at]; at = at + 1; execution_report_message_at = execution_report_message_at + 1
  :: else -> break
  od;
  execution_report_message_at = 0;
  do
  :: execution_report_message_at < 8 -> execution_report_message_record.trd_match_id[execution_report_message_at] = wire[at]; at = at + 1; execution_report_message_at = execution_report_message_at + 1
  :: else -> break
  od;
  execution_report_message_at = 0;
  do
  :: execution_report_message_at < 8 -> execution_report_message_record.price[execution_report_message_at] = wire[at]; at = at + 1; execution_report_message_at = execution_report_message_at + 1
  :: else -> break
  od;
  execution_report_message_at = 0;
  do
  :: execution_report_message_at < 8 -> execution_report_message_record.order_qty[execution_report_message_at] = wire[at]; at = at + 1; execution_report_message_at = execution_report_message_at + 1
  :: else -> break
  od;
  execution_report_message_at = 0;
  do
  :: execution_report_message_at < 8 -> execution_report_message_record.max_floor[execution_report_message_at] = wire[at]; at = at + 1; execution_report_message_at = execution_report_message_at + 1
  :: else -> break
  od;
  execution_report_message_at = 0;
  do
  :: execution_report_message_at < 8 -> execution_report_message_record.cash_order_qty[execution_report_message_at] = wire[at]; at = at + 1; execution_report_message_at = execution_report_message_at + 1
  :: else -> break
  od;
  execution_report_message_at = 0;
  do
  :: execution_report_message_at < 8 -> execution_report_message_record.last_px[execution_report_message_at] = wire[at]; at = at + 1; execution_report_message_at = execution_report_message_at + 1
  :: else -> break
  od;
  execution_report_message_at = 0;
  do
  :: execution_report_message_at < 8 -> execution_report_message_record.last_qty[execution_report_message_at] = wire[at]; at = at + 1; execution_report_message_at = execution_report_message_at + 1
  :: else -> break
  od;
  execution_report_message_at = 0;
  do
  :: execution_report_message_at < 8 -> execution_report_message_record.leaves_qty[execution_report_message_at] = wire[at]; at = at + 1; execution_report_message_at = execution_report_message_at + 1
  :: else -> break
  od;
  execution_report_message_at = 0;
  do
  :: execution_report_message_at < 8 -> execution_report_message_record.cxl_qty[execution_report_message_at] = wire[at]; at = at + 1; execution_report_message_at = execution_report_message_at + 1
  :: else -> break
  od;
  execution_report_message_at = 0;
  do
  :: execution_report_message_at < 8 -> execution_report_message_record.pre_matched_cum_qty[execution_report_message_at] = wire[at]; at = at + 1; execution_report_message_at = execution_report_message_at + 1
  :: else -> break
  od;
  execution_report_message_at = 0;
  do
  :: execution_report_message_at < 4 -> execution_report_message_record.msg_seq_num[execution_report_message_at] = wire[at]; at = at + 1; execution_report_message_at = execution_report_message_at + 1
  :: else -> break
  od;
  execution_report_message_record.ord_cancel_reason = wire[at]; at = at + 1;
  execution_report_message_record.exec_type = wire[at]; at = at + 1;
  execution_report_message_record.ord_status = wire[at]; at = at + 1;
  execution_report_message_record.stipulation_value = wire[at]; at = at + 1;
  execution_report_message_record.side = wire[at]; at = at + 1;
  execution_report_message_record.ord_type = wire[at]; at = at + 1;
  execution_report_message_record.max_price_levels = wire[at]; at = at + 1;
  execution_report_message_record.time_in_force = wire[at]; at = at + 1;
  execution_report_message_record.order_restriction = wire[at]; at = at + 1;
  execution_report_message_record.trade_thru_time = wire[at]; at = at + 1;
  execution_report_message_record.liquidity_type = wire[at]; at = at + 1;
  execution_report_message_record.last_liquidity_ind = wire[at]; at = at + 1;
  execution_report_message_at = 0;
  do
  :: execution_report_message_at < 12 -> execution_report_message_record.account[execution_report_message_at] = wire[at]; at = at + 1; execution_report_message_at = execution_report_message_at + 1
  :: else -> break
  od;
  execution_report_message_at = 0;
  do
  :: execution_report_message_at < 12 -> execution_report_message_record.secondary_cl_ord_id[execution_report_message_at] = wire[at]; at = at + 1; execution_report_message_at = execution_report_message_at + 1
  :: else -> break
  od;
  execution_report_message_at = 0;
  do
  :: execution_report_message_at < 12 -> execution_report_message_record.client_code[execution_report_message_at] = wire[at]; at = at + 1; execution_report_message_at = execution_report_message_at + 1
  :: else -> break
  od;
  execution_report_message_at = 0;
  do
  :: execution_report_message_at < 4 -> execution_report_message_record.board[execution_report_message_at] = wire[at]; at = at + 1; execution_report_message_at = execution_report_message_at + 1
  :: else -> break
  od;
  execution_report_message_at = 0;
  do
  :: execution_report_message_at < 12 -> execution_report_message_record.symbol[execution_report_message_at] = wire[at]; at = at + 1; execution_report_message_at = execution_report_message_at + 1
  :: else -> break
  od;
  execution_report_message_at = 0;
  do
  :: execution_report_message_at < 20 -> execution_report_message_record.broker_ref[execution_report_message_at] = wire[at]; at = at + 1; execution_report_message_at = execution_report_message_at + 1
  :: else -> break
  od;
  execution_report_message_record.compliance_id = wire[at]; at = at + 1;
  skip
}

/* what was read of Execution Report Message is what was written, byte for byte */
inline equal_execution_report_message(execution_report_message_read, execution_report_message_written) {
  execution_report_message_at = 0;
  do
  :: execution_report_message_at < 8 -> assert(execution_report_message_read.sending_time[execution_report_message_at] == execution_report_message_written.sending_time[execution_report_message_at]); execution_report_message_at = execution_report_message_at + 1
  :: else -> break
  od;
  execution_report_message_at = 0;
  do
  :: execution_report_message_at < 8 -> assert(execution_report_message_read.time_stamp[execution_report_message_at] == execution_report_message_written.time_stamp[execution_report_message_at]); execution_report_message_at = execution_report_message_at + 1
  :: else -> break
  od;
  execution_report_message_at = 0;
  do
  :: execution_report_message_at < 8 -> assert(execution_report_message_read.request_time[execution_report_message_at] == execution_report_message_written.request_time[execution_report_message_at]); execution_report_message_at = execution_report_message_at + 1
  :: else -> break
  od;
  execution_report_message_at = 0;
  do
  :: execution_report_message_at < 8 -> assert(execution_report_message_read.cl_ord_id[execution_report_message_at] == execution_report_message_written.cl_ord_id[execution_report_message_at]); execution_report_message_at = execution_report_message_at + 1
  :: else -> break
  od;
  execution_report_message_at = 0;
  do
  :: execution_report_message_at < 8 -> assert(execution_report_message_read.effective_time[execution_report_message_at] == execution_report_message_written.effective_time[execution_report_message_at]); execution_report_message_at = execution_report_message_at + 1
  :: else -> break
  od;
  execution_report_message_at = 0;
  do
  :: execution_report_message_at < 8 -> assert(execution_report_message_read.order_id[execution_report_message_at] == execution_report_message_written.order_id[execution_report_message_at]); execution_report_message_at = execution_report_message_at + 1
  :: else -> break
  od;
  execution_report_message_at = 0;
  do
  :: execution_report_message_at < 8 -> assert(execution_report_message_read.orig_order_id[execution_report_message_at] == execution_report_message_written.orig_order_id[execution_report_message_at]); execution_report_message_at = execution_report_message_at + 1
  :: else -> break
  od;
  execution_report_message_at = 0;
  do
  :: execution_report_message_at < 8 -> assert(execution_report_message_read.md_entry_id[execution_report_message_at] == execution_report_message_written.md_entry_id[execution_report_message_at]); execution_report_message_at = execution_report_message_at + 1
  :: else -> break
  od;
  execution_report_message_at = 0;
  do
  :: execution_report_message_at < 8 -> assert(execution_report_message_read.orig_cl_ord_id[execution_report_message_at] == execution_report_message_written.orig_cl_ord_id[execution_report_message_at]); execution_report_message_at = execution_report_message_at + 1
  :: else -> break
  od;
  execution_report_message_at = 0;
  do
  :: execution_report_message_at < 8 -> assert(execution_report_message_read.trd_match_id[execution_report_message_at] == execution_report_message_written.trd_match_id[execution_report_message_at]); execution_report_message_at = execution_report_message_at + 1
  :: else -> break
  od;
  execution_report_message_at = 0;
  do
  :: execution_report_message_at < 8 -> assert(execution_report_message_read.price[execution_report_message_at] == execution_report_message_written.price[execution_report_message_at]); execution_report_message_at = execution_report_message_at + 1
  :: else -> break
  od;
  execution_report_message_at = 0;
  do
  :: execution_report_message_at < 8 -> assert(execution_report_message_read.order_qty[execution_report_message_at] == execution_report_message_written.order_qty[execution_report_message_at]); execution_report_message_at = execution_report_message_at + 1
  :: else -> break
  od;
  execution_report_message_at = 0;
  do
  :: execution_report_message_at < 8 -> assert(execution_report_message_read.max_floor[execution_report_message_at] == execution_report_message_written.max_floor[execution_report_message_at]); execution_report_message_at = execution_report_message_at + 1
  :: else -> break
  od;
  execution_report_message_at = 0;
  do
  :: execution_report_message_at < 8 -> assert(execution_report_message_read.cash_order_qty[execution_report_message_at] == execution_report_message_written.cash_order_qty[execution_report_message_at]); execution_report_message_at = execution_report_message_at + 1
  :: else -> break
  od;
  execution_report_message_at = 0;
  do
  :: execution_report_message_at < 8 -> assert(execution_report_message_read.last_px[execution_report_message_at] == execution_report_message_written.last_px[execution_report_message_at]); execution_report_message_at = execution_report_message_at + 1
  :: else -> break
  od;
  execution_report_message_at = 0;
  do
  :: execution_report_message_at < 8 -> assert(execution_report_message_read.last_qty[execution_report_message_at] == execution_report_message_written.last_qty[execution_report_message_at]); execution_report_message_at = execution_report_message_at + 1
  :: else -> break
  od;
  execution_report_message_at = 0;
  do
  :: execution_report_message_at < 8 -> assert(execution_report_message_read.leaves_qty[execution_report_message_at] == execution_report_message_written.leaves_qty[execution_report_message_at]); execution_report_message_at = execution_report_message_at + 1
  :: else -> break
  od;
  execution_report_message_at = 0;
  do
  :: execution_report_message_at < 8 -> assert(execution_report_message_read.cxl_qty[execution_report_message_at] == execution_report_message_written.cxl_qty[execution_report_message_at]); execution_report_message_at = execution_report_message_at + 1
  :: else -> break
  od;
  execution_report_message_at = 0;
  do
  :: execution_report_message_at < 8 -> assert(execution_report_message_read.pre_matched_cum_qty[execution_report_message_at] == execution_report_message_written.pre_matched_cum_qty[execution_report_message_at]); execution_report_message_at = execution_report_message_at + 1
  :: else -> break
  od;
  execution_report_message_at = 0;
  do
  :: execution_report_message_at < 4 -> assert(execution_report_message_read.msg_seq_num[execution_report_message_at] == execution_report_message_written.msg_seq_num[execution_report_message_at]); execution_report_message_at = execution_report_message_at + 1
  :: else -> break
  od;
  assert(execution_report_message_read.ord_cancel_reason == execution_report_message_written.ord_cancel_reason);
  assert(execution_report_message_read.exec_type == execution_report_message_written.exec_type);
  assert(execution_report_message_read.ord_status == execution_report_message_written.ord_status);
  assert(execution_report_message_read.stipulation_value == execution_report_message_written.stipulation_value);
  assert(execution_report_message_read.side == execution_report_message_written.side);
  assert(execution_report_message_read.ord_type == execution_report_message_written.ord_type);
  assert(execution_report_message_read.max_price_levels == execution_report_message_written.max_price_levels);
  assert(execution_report_message_read.time_in_force == execution_report_message_written.time_in_force);
  assert(execution_report_message_read.order_restriction == execution_report_message_written.order_restriction);
  assert(execution_report_message_read.trade_thru_time == execution_report_message_written.trade_thru_time);
  assert(execution_report_message_read.liquidity_type == execution_report_message_written.liquidity_type);
  assert(execution_report_message_read.last_liquidity_ind == execution_report_message_written.last_liquidity_ind);
  execution_report_message_at = 0;
  do
  :: execution_report_message_at < 12 -> assert(execution_report_message_read.account[execution_report_message_at] == execution_report_message_written.account[execution_report_message_at]); execution_report_message_at = execution_report_message_at + 1
  :: else -> break
  od;
  execution_report_message_at = 0;
  do
  :: execution_report_message_at < 12 -> assert(execution_report_message_read.secondary_cl_ord_id[execution_report_message_at] == execution_report_message_written.secondary_cl_ord_id[execution_report_message_at]); execution_report_message_at = execution_report_message_at + 1
  :: else -> break
  od;
  execution_report_message_at = 0;
  do
  :: execution_report_message_at < 12 -> assert(execution_report_message_read.client_code[execution_report_message_at] == execution_report_message_written.client_code[execution_report_message_at]); execution_report_message_at = execution_report_message_at + 1
  :: else -> break
  od;
  execution_report_message_at = 0;
  do
  :: execution_report_message_at < 4 -> assert(execution_report_message_read.board[execution_report_message_at] == execution_report_message_written.board[execution_report_message_at]); execution_report_message_at = execution_report_message_at + 1
  :: else -> break
  od;
  execution_report_message_at = 0;
  do
  :: execution_report_message_at < 12 -> assert(execution_report_message_read.symbol[execution_report_message_at] == execution_report_message_written.symbol[execution_report_message_at]); execution_report_message_at = execution_report_message_at + 1
  :: else -> break
  od;
  execution_report_message_at = 0;
  do
  :: execution_report_message_at < 20 -> assert(execution_report_message_read.broker_ref[execution_report_message_at] == execution_report_message_written.broker_ref[execution_report_message_at]); execution_report_message_at = execution_report_message_at + 1
  :: else -> break
  od;
  assert(execution_report_message_read.compliance_id == execution_report_message_written.compliance_id);
  skip
}

/* ---- Order Mass Cancel Report Message: 44 bytes ------------------------------ */

/* OrderMassCancelReportMessage */
typedef OrderMassCancelReportMessage {
  byte sending_time[8];
  byte time_stamp[8];
  byte request_time[8];
  byte cl_ord_id[8];
  byte total_affected_orders[8];
  byte msg_seq_num[4]
};

int order_mass_cancel_report_message_at;

/* every byte of Order Mass Cancel Report Message set to one value */
inline fill_order_mass_cancel_report_message(order_mass_cancel_report_message_record, order_mass_cancel_report_message_value) {
  order_mass_cancel_report_message_at = 0;
  do
  :: order_mass_cancel_report_message_at < 8 -> order_mass_cancel_report_message_record.sending_time[order_mass_cancel_report_message_at] = order_mass_cancel_report_message_value; order_mass_cancel_report_message_at = order_mass_cancel_report_message_at + 1
  :: else -> break
  od;
  order_mass_cancel_report_message_at = 0;
  do
  :: order_mass_cancel_report_message_at < 8 -> order_mass_cancel_report_message_record.time_stamp[order_mass_cancel_report_message_at] = order_mass_cancel_report_message_value; order_mass_cancel_report_message_at = order_mass_cancel_report_message_at + 1
  :: else -> break
  od;
  order_mass_cancel_report_message_at = 0;
  do
  :: order_mass_cancel_report_message_at < 8 -> order_mass_cancel_report_message_record.request_time[order_mass_cancel_report_message_at] = order_mass_cancel_report_message_value; order_mass_cancel_report_message_at = order_mass_cancel_report_message_at + 1
  :: else -> break
  od;
  order_mass_cancel_report_message_at = 0;
  do
  :: order_mass_cancel_report_message_at < 8 -> order_mass_cancel_report_message_record.cl_ord_id[order_mass_cancel_report_message_at] = order_mass_cancel_report_message_value; order_mass_cancel_report_message_at = order_mass_cancel_report_message_at + 1
  :: else -> break
  od;
  order_mass_cancel_report_message_at = 0;
  do
  :: order_mass_cancel_report_message_at < 8 -> order_mass_cancel_report_message_record.total_affected_orders[order_mass_cancel_report_message_at] = order_mass_cancel_report_message_value; order_mass_cancel_report_message_at = order_mass_cancel_report_message_at + 1
  :: else -> break
  od;
  order_mass_cancel_report_message_at = 0;
  do
  :: order_mass_cancel_report_message_at < 4 -> order_mass_cancel_report_message_record.msg_seq_num[order_mass_cancel_report_message_at] = order_mass_cancel_report_message_value; order_mass_cancel_report_message_at = order_mass_cancel_report_message_at + 1
  :: else -> break
  od;
  skip
}

/* each byte of Order Mass Cancel Report Message set to where it lies, so a field read out of place says so */
inline ramp_order_mass_cancel_report_message(order_mass_cancel_report_message_record, order_mass_cancel_report_message_base) {
  order_mass_cancel_report_message_at = 0;
  do
  :: order_mass_cancel_report_message_at < 8 -> order_mass_cancel_report_message_record.sending_time[order_mass_cancel_report_message_at] = (order_mass_cancel_report_message_base + 0 + order_mass_cancel_report_message_at + 1) % 256; order_mass_cancel_report_message_at = order_mass_cancel_report_message_at + 1
  :: else -> break
  od;
  order_mass_cancel_report_message_at = 0;
  do
  :: order_mass_cancel_report_message_at < 8 -> order_mass_cancel_report_message_record.time_stamp[order_mass_cancel_report_message_at] = (order_mass_cancel_report_message_base + 8 + order_mass_cancel_report_message_at + 1) % 256; order_mass_cancel_report_message_at = order_mass_cancel_report_message_at + 1
  :: else -> break
  od;
  order_mass_cancel_report_message_at = 0;
  do
  :: order_mass_cancel_report_message_at < 8 -> order_mass_cancel_report_message_record.request_time[order_mass_cancel_report_message_at] = (order_mass_cancel_report_message_base + 16 + order_mass_cancel_report_message_at + 1) % 256; order_mass_cancel_report_message_at = order_mass_cancel_report_message_at + 1
  :: else -> break
  od;
  order_mass_cancel_report_message_at = 0;
  do
  :: order_mass_cancel_report_message_at < 8 -> order_mass_cancel_report_message_record.cl_ord_id[order_mass_cancel_report_message_at] = (order_mass_cancel_report_message_base + 24 + order_mass_cancel_report_message_at + 1) % 256; order_mass_cancel_report_message_at = order_mass_cancel_report_message_at + 1
  :: else -> break
  od;
  order_mass_cancel_report_message_at = 0;
  do
  :: order_mass_cancel_report_message_at < 8 -> order_mass_cancel_report_message_record.total_affected_orders[order_mass_cancel_report_message_at] = (order_mass_cancel_report_message_base + 32 + order_mass_cancel_report_message_at + 1) % 256; order_mass_cancel_report_message_at = order_mass_cancel_report_message_at + 1
  :: else -> break
  od;
  order_mass_cancel_report_message_at = 0;
  do
  :: order_mass_cancel_report_message_at < 4 -> order_mass_cancel_report_message_record.msg_seq_num[order_mass_cancel_report_message_at] = (order_mass_cancel_report_message_base + 40 + order_mass_cancel_report_message_at + 1) % 256; order_mass_cancel_report_message_at = order_mass_cancel_report_message_at + 1
  :: else -> break
  od;
  skip
}

/* Order Mass Cancel Report Message to the wire, 44 bytes from where the cursor stands */
inline encode_order_mass_cancel_report_message(order_mass_cancel_report_message_record) {
  order_mass_cancel_report_message_at = 0;
  do
  :: order_mass_cancel_report_message_at < 8 -> wire[at] = order_mass_cancel_report_message_record.sending_time[order_mass_cancel_report_message_at]; at = at + 1; order_mass_cancel_report_message_at = order_mass_cancel_report_message_at + 1
  :: else -> break
  od;
  order_mass_cancel_report_message_at = 0;
  do
  :: order_mass_cancel_report_message_at < 8 -> wire[at] = order_mass_cancel_report_message_record.time_stamp[order_mass_cancel_report_message_at]; at = at + 1; order_mass_cancel_report_message_at = order_mass_cancel_report_message_at + 1
  :: else -> break
  od;
  order_mass_cancel_report_message_at = 0;
  do
  :: order_mass_cancel_report_message_at < 8 -> wire[at] = order_mass_cancel_report_message_record.request_time[order_mass_cancel_report_message_at]; at = at + 1; order_mass_cancel_report_message_at = order_mass_cancel_report_message_at + 1
  :: else -> break
  od;
  order_mass_cancel_report_message_at = 0;
  do
  :: order_mass_cancel_report_message_at < 8 -> wire[at] = order_mass_cancel_report_message_record.cl_ord_id[order_mass_cancel_report_message_at]; at = at + 1; order_mass_cancel_report_message_at = order_mass_cancel_report_message_at + 1
  :: else -> break
  od;
  order_mass_cancel_report_message_at = 0;
  do
  :: order_mass_cancel_report_message_at < 8 -> wire[at] = order_mass_cancel_report_message_record.total_affected_orders[order_mass_cancel_report_message_at]; at = at + 1; order_mass_cancel_report_message_at = order_mass_cancel_report_message_at + 1
  :: else -> break
  od;
  order_mass_cancel_report_message_at = 0;
  do
  :: order_mass_cancel_report_message_at < 4 -> wire[at] = order_mass_cancel_report_message_record.msg_seq_num[order_mass_cancel_report_message_at]; at = at + 1; order_mass_cancel_report_message_at = order_mass_cancel_report_message_at + 1
  :: else -> break
  od;
  skip
}

/* Order Mass Cancel Report Message off the wire, 44 bytes from where the cursor stands */
inline decode_order_mass_cancel_report_message(order_mass_cancel_report_message_record) {
  order_mass_cancel_report_message_at = 0;
  do
  :: order_mass_cancel_report_message_at < 8 -> order_mass_cancel_report_message_record.sending_time[order_mass_cancel_report_message_at] = wire[at]; at = at + 1; order_mass_cancel_report_message_at = order_mass_cancel_report_message_at + 1
  :: else -> break
  od;
  order_mass_cancel_report_message_at = 0;
  do
  :: order_mass_cancel_report_message_at < 8 -> order_mass_cancel_report_message_record.time_stamp[order_mass_cancel_report_message_at] = wire[at]; at = at + 1; order_mass_cancel_report_message_at = order_mass_cancel_report_message_at + 1
  :: else -> break
  od;
  order_mass_cancel_report_message_at = 0;
  do
  :: order_mass_cancel_report_message_at < 8 -> order_mass_cancel_report_message_record.request_time[order_mass_cancel_report_message_at] = wire[at]; at = at + 1; order_mass_cancel_report_message_at = order_mass_cancel_report_message_at + 1
  :: else -> break
  od;
  order_mass_cancel_report_message_at = 0;
  do
  :: order_mass_cancel_report_message_at < 8 -> order_mass_cancel_report_message_record.cl_ord_id[order_mass_cancel_report_message_at] = wire[at]; at = at + 1; order_mass_cancel_report_message_at = order_mass_cancel_report_message_at + 1
  :: else -> break
  od;
  order_mass_cancel_report_message_at = 0;
  do
  :: order_mass_cancel_report_message_at < 8 -> order_mass_cancel_report_message_record.total_affected_orders[order_mass_cancel_report_message_at] = wire[at]; at = at + 1; order_mass_cancel_report_message_at = order_mass_cancel_report_message_at + 1
  :: else -> break
  od;
  order_mass_cancel_report_message_at = 0;
  do
  :: order_mass_cancel_report_message_at < 4 -> order_mass_cancel_report_message_record.msg_seq_num[order_mass_cancel_report_message_at] = wire[at]; at = at + 1; order_mass_cancel_report_message_at = order_mass_cancel_report_message_at + 1
  :: else -> break
  od;
  skip
}

/* what was read of Order Mass Cancel Report Message is what was written, byte for byte */
inline equal_order_mass_cancel_report_message(order_mass_cancel_report_message_read, order_mass_cancel_report_message_written) {
  order_mass_cancel_report_message_at = 0;
  do
  :: order_mass_cancel_report_message_at < 8 -> assert(order_mass_cancel_report_message_read.sending_time[order_mass_cancel_report_message_at] == order_mass_cancel_report_message_written.sending_time[order_mass_cancel_report_message_at]); order_mass_cancel_report_message_at = order_mass_cancel_report_message_at + 1
  :: else -> break
  od;
  order_mass_cancel_report_message_at = 0;
  do
  :: order_mass_cancel_report_message_at < 8 -> assert(order_mass_cancel_report_message_read.time_stamp[order_mass_cancel_report_message_at] == order_mass_cancel_report_message_written.time_stamp[order_mass_cancel_report_message_at]); order_mass_cancel_report_message_at = order_mass_cancel_report_message_at + 1
  :: else -> break
  od;
  order_mass_cancel_report_message_at = 0;
  do
  :: order_mass_cancel_report_message_at < 8 -> assert(order_mass_cancel_report_message_read.request_time[order_mass_cancel_report_message_at] == order_mass_cancel_report_message_written.request_time[order_mass_cancel_report_message_at]); order_mass_cancel_report_message_at = order_mass_cancel_report_message_at + 1
  :: else -> break
  od;
  order_mass_cancel_report_message_at = 0;
  do
  :: order_mass_cancel_report_message_at < 8 -> assert(order_mass_cancel_report_message_read.cl_ord_id[order_mass_cancel_report_message_at] == order_mass_cancel_report_message_written.cl_ord_id[order_mass_cancel_report_message_at]); order_mass_cancel_report_message_at = order_mass_cancel_report_message_at + 1
  :: else -> break
  od;
  order_mass_cancel_report_message_at = 0;
  do
  :: order_mass_cancel_report_message_at < 8 -> assert(order_mass_cancel_report_message_read.total_affected_orders[order_mass_cancel_report_message_at] == order_mass_cancel_report_message_written.total_affected_orders[order_mass_cancel_report_message_at]); order_mass_cancel_report_message_at = order_mass_cancel_report_message_at + 1
  :: else -> break
  od;
  order_mass_cancel_report_message_at = 0;
  do
  :: order_mass_cancel_report_message_at < 4 -> assert(order_mass_cancel_report_message_read.msg_seq_num[order_mass_cancel_report_message_at] == order_mass_cancel_report_message_written.msg_seq_num[order_mass_cancel_report_message_at]); order_mass_cancel_report_message_at = order_mass_cancel_report_message_at + 1
  :: else -> break
  od;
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

/* Retransmission Message: encoded, read back, and compared */
proctype check_retransmission_message() {
  RetransmissionMessage retransmission_message_sent;
  RetransmissionMessage retransmission_message_got;
  int pattern;

  if
  :: pattern = 0
  :: pattern = 1
  :: pattern = 2
  :: pattern = 3
  fi;

  if
  :: pattern == 0 -> fill_retransmission_message(retransmission_message_sent, 0)
  :: pattern == 1 -> fill_retransmission_message(retransmission_message_sent, 32)
  :: pattern == 2 -> fill_retransmission_message(retransmission_message_sent, 255)
  :: else -> ramp_retransmission_message(retransmission_message_sent, 0)
  fi;

  atomic {
    at = 0;
    encode_retransmission_message(retransmission_message_sent);
    assert(at == 28);
    at = 0;
    decode_retransmission_message(retransmission_message_got);
    assert(at == 28);
    equal_retransmission_message(retransmission_message_got, retransmission_message_sent)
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

/* Session Reject Message: encoded, read back, and compared */
proctype check_session_reject_message() {
  SessionRejectMessage session_reject_message_sent;
  SessionRejectMessage session_reject_message_got;
  int pattern;

  if
  :: pattern = 0
  :: pattern = 1
  :: pattern = 2
  :: pattern = 3
  fi;

  if
  :: pattern == 0 -> fill_session_reject_message(session_reject_message_sent, 0)
  :: pattern == 1 -> fill_session_reject_message(session_reject_message_sent, 32)
  :: pattern == 2 -> fill_session_reject_message(session_reject_message_sent, 255)
  :: else -> ramp_session_reject_message(session_reject_message_sent, 0)
  fi;

  atomic {
    at = 0;
    encode_session_reject_message(session_reject_message_sent);
    assert(at == 21);
    at = 0;
    decode_session_reject_message(session_reject_message_got);
    assert(at == 21);
    equal_session_reject_message(session_reject_message_got, session_reject_message_sent)
  }
}

/* Establishment Ack Message: encoded, read back, and compared */
proctype check_establishment_ack_message() {
  EstablishmentAckMessage establishment_ack_message_sent;
  EstablishmentAckMessage establishment_ack_message_got;
  int pattern;

  if
  :: pattern = 0
  :: pattern = 1
  :: pattern = 2
  :: pattern = 3
  fi;

  if
  :: pattern == 0 -> fill_establishment_ack_message(establishment_ack_message_sent, 0)
  :: pattern == 1 -> fill_establishment_ack_message(establishment_ack_message_sent, 32)
  :: pattern == 2 -> fill_establishment_ack_message(establishment_ack_message_sent, 255)
  :: else -> ramp_establishment_ack_message(establishment_ack_message_sent, 0)
  fi;

  atomic {
    at = 0;
    encode_establishment_ack_message(establishment_ack_message_sent);
    assert(at == 34);
    at = 0;
    decode_establishment_ack_message(establishment_ack_message_got);
    assert(at == 34);
    equal_establishment_ack_message(establishment_ack_message_got, establishment_ack_message_sent)
  }
}

/* Establishment Reject Message: encoded, read back, and compared */
proctype check_establishment_reject_message() {
  EstablishmentRejectMessage establishment_reject_message_sent;
  EstablishmentRejectMessage establishment_reject_message_got;
  int pattern;

  if
  :: pattern = 0
  :: pattern = 1
  :: pattern = 2
  :: pattern = 3
  fi;

  if
  :: pattern == 0 -> fill_establishment_reject_message(establishment_reject_message_sent, 0)
  :: pattern == 1 -> fill_establishment_reject_message(establishment_reject_message_sent, 32)
  :: pattern == 2 -> fill_establishment_reject_message(establishment_reject_message_sent, 255)
  :: else -> ramp_establishment_reject_message(establishment_reject_message_sent, 0)
  fi;

  atomic {
    at = 0;
    encode_establishment_reject_message(establishment_reject_message_sent);
    assert(at == 26);
    at = 0;
    decode_establishment_reject_message(establishment_reject_message_got);
    assert(at == 26);
    equal_establishment_reject_message(establishment_reject_message_got, establishment_reject_message_sent)
  }
}

/* Change Password Ack Message: encoded, read back, and compared */
proctype check_change_password_ack_message() {
  ChangePasswordAckMessage change_password_ack_message_sent;
  ChangePasswordAckMessage change_password_ack_message_got;
  int pattern;

  if
  :: pattern = 0
  :: pattern = 1
  :: pattern = 2
  :: pattern = 3
  fi;

  if
  :: pattern == 0 -> fill_change_password_ack_message(change_password_ack_message_sent, 0)
  :: pattern == 1 -> fill_change_password_ack_message(change_password_ack_message_sent, 32)
  :: pattern == 2 -> fill_change_password_ack_message(change_password_ack_message_sent, 255)
  :: else -> ramp_change_password_ack_message(change_password_ack_message_sent, 0)
  fi;

  atomic {
    at = 0;
    encode_change_password_ack_message(change_password_ack_message_sent);
    assert(at == 32);
    at = 0;
    decode_change_password_ack_message(change_password_ack_message_got);
    assert(at == 32);
    equal_change_password_ack_message(change_password_ack_message_got, change_password_ack_message_sent)
  }
}

/* Change Password Reject Message: encoded, read back, and compared */
proctype check_change_password_reject_message() {
  ChangePasswordRejectMessage change_password_reject_message_sent;
  ChangePasswordRejectMessage change_password_reject_message_got;
  int pattern;

  if
  :: pattern = 0
  :: pattern = 1
  :: pattern = 2
  :: pattern = 3
  fi;

  if
  :: pattern == 0 -> fill_change_password_reject_message(change_password_reject_message_sent, 0)
  :: pattern == 1 -> fill_change_password_reject_message(change_password_reject_message_sent, 32)
  :: pattern == 2 -> fill_change_password_reject_message(change_password_reject_message_sent, 255)
  :: else -> ramp_change_password_reject_message(change_password_reject_message_sent, 0)
  fi;

  atomic {
    at = 0;
    encode_change_password_reject_message(change_password_reject_message_sent);
    assert(at == 26);
    at = 0;
    decode_change_password_reject_message(change_password_reject_message_got);
    assert(at == 26);
    equal_change_password_reject_message(change_password_reject_message_got, change_password_reject_message_sent)
  }
}

/* Business Message Reject Message: encoded, read back, and compared */
proctype check_business_message_reject_message() {
  BusinessMessageRejectMessage business_message_reject_message_sent;
  BusinessMessageRejectMessage business_message_reject_message_got;
  int pattern;

  if
  :: pattern = 0
  :: pattern = 1
  :: pattern = 2
  :: pattern = 3
  fi;

  if
  :: pattern == 0 -> fill_business_message_reject_message(business_message_reject_message_sent, 0)
  :: pattern == 1 -> fill_business_message_reject_message(business_message_reject_message_sent, 32)
  :: pattern == 2 -> fill_business_message_reject_message(business_message_reject_message_sent, 255)
  :: else -> ramp_business_message_reject_message(business_message_reject_message_sent, 0)
  fi;

  atomic {
    at = 0;
    encode_business_message_reject_message(business_message_reject_message_sent);
    assert(at == 38);
    at = 0;
    decode_business_message_reject_message(business_message_reject_message_got);
    assert(at == 38);
    equal_business_message_reject_message(business_message_reject_message_got, business_message_reject_message_sent)
  }
}

/* Execution Report Message: encoded, read back, and compared */
proctype check_execution_report_message() {
  ExecutionReportMessage execution_report_message_sent;
  ExecutionReportMessage execution_report_message_got;
  int pattern;

  if
  :: pattern = 0
  :: pattern = 1
  :: pattern = 2
  :: pattern = 3
  fi;

  if
  :: pattern == 0 -> fill_execution_report_message(execution_report_message_sent, 0)
  :: pattern == 1 -> fill_execution_report_message(execution_report_message_sent, 32)
  :: pattern == 2 -> fill_execution_report_message(execution_report_message_sent, 255)
  :: else -> ramp_execution_report_message(execution_report_message_sent, 0)
  fi;

  atomic {
    at = 0;
    encode_execution_report_message(execution_report_message_sent);
    assert(at == 241);
    at = 0;
    decode_execution_report_message(execution_report_message_got);
    assert(at == 241);
    equal_execution_report_message(execution_report_message_got, execution_report_message_sent)
  }
}

/* Order Mass Cancel Report Message: encoded, read back, and compared */
proctype check_order_mass_cancel_report_message() {
  OrderMassCancelReportMessage order_mass_cancel_report_message_sent;
  OrderMassCancelReportMessage order_mass_cancel_report_message_got;
  int pattern;

  if
  :: pattern = 0
  :: pattern = 1
  :: pattern = 2
  :: pattern = 3
  fi;

  if
  :: pattern == 0 -> fill_order_mass_cancel_report_message(order_mass_cancel_report_message_sent, 0)
  :: pattern == 1 -> fill_order_mass_cancel_report_message(order_mass_cancel_report_message_sent, 32)
  :: pattern == 2 -> fill_order_mass_cancel_report_message(order_mass_cancel_report_message_sent, 255)
  :: else -> ramp_order_mass_cancel_report_message(order_mass_cancel_report_message_sent, 0)
  fi;

  atomic {
    at = 0;
    encode_order_mass_cancel_report_message(order_mass_cancel_report_message_sent);
    assert(at == 44);
    at = 0;
    decode_order_mass_cancel_report_message(order_mass_cancel_report_message_got);
    assert(at == 44);
    equal_order_mass_cancel_report_message(order_mass_cancel_report_message_got, order_mass_cancel_report_message_sent)
  }
}

/* one checking process, chosen nondeterministically, so every one of them runs */
init {
  if
  :: run check_sbe_header()
  :: run check_sequence_message()
  :: run check_retransmission_message()
  :: run check_terminate_message()
  :: run check_session_reject_message()
  :: run check_establishment_ack_message()
  :: run check_establishment_reject_message()
  :: run check_change_password_ack_message()
  :: run check_change_password_reject_message()
  :: run check_business_message_reject_message()
  :: run check_execution_report_message()
  :: run check_order_mass_cancel_report_message()
  fi
}
