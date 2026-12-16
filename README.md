# Juego de rol en Prolog

Área/Categoría: Lenguajes de Programación | Periodo: 2026-2 | Estado: Completado

## Equipo de trabajo

- [Jeremy Llerena](https://github.com/AlexGamerylo)

## Capturas / Demo

![Vista principal](docs/screenshots/main.png)

## Funcionalidad

- [x] Hechos de personajes, misiones, inventarios y armas [Commit](https://github.com/AlexGamerylo/lenguajes-programacion/commit/32045c3)
- [x] Reglas de XP y daño acumulado con recursión, comparación de personajes [Commit](https://github.com/AlexGamerylo/lenguajes-programacion/commit/be38db0)
- [x] Requisitos de misión, fusión de inventarios con `append/3` y reporte narrativo [Commit](https://github.com/AlexGamerylo/lenguajes-programacion/commit/a7a5708)

## Tecnologías

`Prolog` | `SWI-Prolog`

## Ejecución

```bash
git clone https://github.com/AlexGamerylo/lenguajes-programacion.git
cd lenguajes-programacion
swipl clase.pl
?- generar_reporte('Rin', m3, Msg).
```

## Métricas de Progreso

| Indicador | Valor |
|---|---|
| Commits totales | 13 |
| Issues/PRs fusionados | 2/2 issues · 5/5 PRs |
| Cobertura de pruebas | 0 % |
| Última actualización | 2026-12-16 |

## Retrospectiva y Aprendizajes

- **Habilidades desarrolladas:** modelar un problema con hechos y reglas, y usar recursión en lugar de ciclos.
- **Qué funcionó bien:** separar los datos (personajes, misiones) de las reglas que los consultan.
- **Qué se podría mejorar:** un error de sintaxis en `generar_reporte` pasó sin probar; conviene cargar el archivo y correr consultas antes de cada commit.
- **Conceptos técnicos clave aplicados:** paradigma lógico, unificación, backtracking, recursión con caso base y listas (`member/2`, `append/3`).
