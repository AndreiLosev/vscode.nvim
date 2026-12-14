<?php

namespace Foo\Bar;
//        ^^^ @php.namespace
//            ^^^ @php.namespace

use Baz as Baaz;
//  ^^^ @type
//         ^^^^ @type.definition

use Foo\Baz as Baaz;
//  ^^^ @php.namespace
//      ^^^ @type
//             ^^^^ @type.definition

class Foo {
    public function foo() {
        new Foo\Bar();
//          ^^^ @php.namespace
//              ^^^ @type
        new Bar();
//          ^^^ @type
        return Foo\Bar::class;
//             ^^^ @php.namespace
//                 ^^^ @type
    }
}