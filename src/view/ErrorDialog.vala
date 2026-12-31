/*
 * brickman -- Brick Manager for LEGO MINDSTORMS EV3/ev3dev
 *
 * Copyright (C) 2026 David Lechner <david@lechnology.com>
 *
 * This program is free software: you can redistribute it and/or modify
 * it under the terms of the GNU General Public License as published by
 * the Free Software Foundation, either version 3 of the License, or
 * (at your option) any later version.
 *
 * This program is distributed in the hope that it will be useful,
 * but WITHOUT ANY WARRANTY; without even the implied warranty of
 * MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
 * GNU General Public License for more details.
 *
 * You should have received a copy of the GNU General Public License
 * along with this program.  If not, see <http://www.gnu.org/licenses/>.
 */

using Ev3devKit.Ui;

namespace BrickManager {
    /**
     * Dialog that says what did not work and shows the message of the error.
     */
    public class ErrorDialog : MessageDialog {
        /**
         * @param what What did not work, for example "Could not connect".
         * @param err The error.
         */
        public ErrorDialog (string what, Error err) {
            base (what, get_text (err));
        }

        // Only use a different text if there is no doubt about the meaning. The same error
        // often has several causes.
        static string get_text (Error err) {
            if (err is IOError.TIMED_OUT) {
                return "It took too long.";
            }
            // removes the name of the D-Bus error
            DBusError.strip_remote_error (err);
            if (err.message == "br-connection-page-timeout") {
                return "The device did not answer.";
            }
            // BlueZ has short codes, for example "br-connection-not-supported"
            const string PREFIX = "br-connection-";
            if (err.message.has_prefix (PREFIX) && err.message.length > PREFIX.length) {
                var text = err.message.substring (PREFIX.length).replace ("-", " ");
                return text.substring (0, 1).up () + text.substring (1);
            }
            return err.message;
        }
    }
}
