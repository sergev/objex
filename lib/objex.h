// The objex library: the root class and the classes of the literals.
// A program includes this header and nothing of a system.
#pragma once

typedef __SIZE_TYPE__ size_t;
typedef unsigned long NSUInteger;
typedef long NSInteger;
typedef signed char BOOL;
#define YES __objc_yes
#define NO __objc_no
#define nil ((id)0)
#define Nil ((Class)0)

@class NSString, NSArray, Protocol;

// A class that adopts Value makes objects that cannot change, and of
// which there is one for each content (docs/Semantics.md §11). The object
// may be changed until its init returns. It is compared by -isEqual: and
// -hash if the class defines them, else by its ivars.
@protocol Value
@end

__attribute__((objc_root_class))
@interface Object
+ (instancetype)alloc;
+ (instancetype)new;
- (instancetype)init;
- (void)dealloc;
// The live instances of this class and of its subclasses.
+ (NSArray *)all;
+ (Class)class;
- (Class)class;
+ (Class)superclass;
+ (const char *)name;
- (BOOL)isEqual:(id)other;
- (NSUInteger)hash;
- (BOOL)isKindOf:(Class)cls;
- (BOOL)respondsTo:(SEL)sel;
- (BOOL)conformsTo:(Protocol *)protocol;
// A Value is its own copy. Other objects have none.
- (id)copy;
@end

// The class of blocks: the runtime makes the classes of block literals
// its subclasses when the library is loaded.
@interface Block : Object
// A block on the stack is moved to the heap; one there is retained.
- (id)copy;
@end

// The objects of @protocol(P).
@interface Protocol : Object
- (const char *)name;
@end

// A block the runtime keeps true (docs/Semantics.md §10).
@interface Keeper : Object
// The block runs no more.
- (void)stop;
@end

// The class of World.moment.
@interface Moment : Object
@end

// A world holds states of objects that differ from those in its parent,
// the world in which it was made (docs/Semantics.md §12).
//
//     World *w = [World new];
//     @synchronized (w) { ... }   // changes made here are seen only in w
//     [w commit];                 // or: makes them in the parent
@interface World : Object
// Makes the differences of this world in its parent, as one moment there,
// and leaves this world without differences.
- (void)commit;

// What a moment is made with (docs/Semantics.md §8):
//
//     @synchronized (World.moment) { ... }
//
// The changes in the block take effect together when it is left, and none
// of them if it is left by an exception.
@property (class, readonly) Moment *moment;

// Runs the block now, and again after every moment that changed an object
// the block consulted, until the keeper is stopped.
+ (Keeper *)keep:(void (^)(void))block;

// Keeps what is needed to undo this many moments of the main world. None
// are kept at first.
+ (void)keepHistory:(long)moments;
// Undoes the last moment, or does again the last one undone. NO if there
// is none.
+ (BOOL)undo;
+ (BOOL)redo;
@end

// What the runtime throws when a rule of the language is broken: a change
// inside a question, a question that asks itself.
@interface Fault : Object
@property (readonly) const char *text;
@end

// The compiler fixes the names of the literals' classes. In programs they
// go by the shorter names.
@class NSNumber, NSArray, NSDictionary;
@compatibility_alias Number NSNumber;
@compatibility_alias String NSString;
@compatibility_alias Array NSArray;
@compatibility_alias Dictionary NSDictionary;

// @42, @1.5, @YES, @'c'
@interface NSNumber : Object <Value>
+ (NSNumber *)numberWithChar:(char)v;
+ (NSNumber *)numberWithUnsignedChar:(unsigned char)v;
+ (NSNumber *)numberWithShort:(short)v;
+ (NSNumber *)numberWithUnsignedShort:(unsigned short)v;
+ (NSNumber *)numberWithInt:(int)v;
+ (NSNumber *)numberWithUnsignedInt:(unsigned)v;
+ (NSNumber *)numberWithLong:(long)v;
+ (NSNumber *)numberWithUnsignedLong:(unsigned long)v;
+ (NSNumber *)numberWithLongLong:(long long)v;
+ (NSNumber *)numberWithUnsignedLongLong:(unsigned long long)v;
+ (NSNumber *)numberWithFloat:(float)v;
+ (NSNumber *)numberWithDouble:(double)v;
+ (NSNumber *)numberWithBool:(BOOL)v;
@property (readonly) long longValue;
@property (readonly) int intValue;
@property (readonly) double doubleValue;
@property (readonly) BOOL boolValue;
// Whether the number was made from a float or a double. @1 and @1.0 are
// different numbers.
@property (readonly) BOOL isReal;
@end

// @"text", @(cstring). A string is a sequence of UTF-8 bytes.
@interface NSString : Object <Value>
+ (NSString *)stringWithUTF8String:(const char *)text;
@property (readonly) NSUInteger length;
@property (readonly) const char *UTF8String;
// This string followed by another.
- (NSString *)with:(NSString *)other;
@end

// The class of the string objects the compiler lays out.
@interface NSConstantString : NSString
@end

typedef struct {
    unsigned long state;
    id __unsafe_unretained *itemsPtr;
    unsigned long *mutationsPtr;
    unsigned long extra[5];
} NSFastEnumerationState;

// @[a, b]
@interface NSArray<T> : Object <Value>
+ (NSArray<T> *)arrayWithObjects:(const T[])objects count:(NSUInteger)count;
@property (readonly) NSUInteger count;
- (T)objectAtIndexedSubscript:(NSUInteger)index;
// This array with one more object at the end.
- (NSArray<T> *)with:(T)object;
- (NSUInteger)countByEnumeratingWithState:(NSFastEnumerationState *)state
                                  objects:(id __unsafe_unretained[])buffer
                                    count:(NSUInteger)len;
@end

// @{k: v}. for...in goes over the keys, in the order they were given.
@interface NSDictionary<K, V> : Object <Value>
+ (NSDictionary<K, V> *)dictionaryWithObjects:(const V[])objects
                                      forKeys:(const K[])keys
                                        count:(NSUInteger)count;
@property (readonly) NSUInteger count;
- (V)objectForKeyedSubscript:(K)key;
// This dictionary with one more key, or a new object for a key it has.
- (NSDictionary<K, V> *)with:(V)object forKey:(K)key;
- (NSUInteger)countByEnumeratingWithState:(NSFastEnumerationState *)state
                                  objects:(id __unsafe_unretained[])buffer
                                    count:(NSUInteger)len;
@end
