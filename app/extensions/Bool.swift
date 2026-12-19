
/* ################################################################## */
/* ### Copyright © 2026—2027 Maxim Rysevets. All rights reserved. ### */
/* ################################################################## */

extension Bool {

    static func &= (lhs: inout Bool, rhs: Bool) {
        lhs = lhs && rhs
    }

}
