#ifndef HM_H
#define HM_H

#include <stdbool.h>
#include <stdint.h>

typedef struct {
  int32_t x, y;
} hm_point;

#define HM_DECLARE(P, K, V)                                                    \
  typedef struct P P##_t;                                                      \
  P##_t *P##_create(void);                                                     \
  void P##_destroy(P##_t *m);                                                  \
  bool P##_put(P##_t *m, K key, V val);                                        \
  bool P##_get(const P##_t *m, K key, V *out);                                 \
  V *P##_get_ptr(const P##_t *m, K key);                                       \
  V *P##_get_or_put(P##_t *m, K key, bool *found);                             \
  bool P##_contains(const P##_t *m, K key);                                    \
  bool P##_remove(P##_t *m, K key);                                            \
  bool P##_fetch_remove(P##_t *m, K key, V *out);                              \
  uint32_t P##_count(const P##_t *m);                                          \
  uint32_t P##_capacity(const P##_t *m);                                       \
  bool P##_ensure_total_capacity(P##_t *m, uint32_t n);                        \
  void P##_clear_retaining_capacity(P##_t *m);                                 \
  void P##_clear_and_free(P##_t *m);                                           \
  bool P##_next(const P##_t *m, uint32_t *cursor, K *key, V *val);

HM_DECLARE(hm, int64_t, int64_t)
HM_DECLARE(pm, hm_point, int64_t)

#endif
