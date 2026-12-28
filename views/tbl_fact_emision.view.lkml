view: tbl_fact_emision {
  sql_table_name: `qlts-dev-mx-au-oro-operaciones.comercial.TBL_FACT_EMI` ;;

  # ==========================================
  # 1. LLAVES SUBROGADAS
  # ==========================================

  dimension: sk_fecha_emision {
    type: string
    hidden: yes
    sql: TO_HEX(${TABLE}.SK_FECHA_EMISION) ;;
  }

  dimension: sk_asegurado {
    type: string
    hidden: yes
    sql: TO_HEX(${TABLE}.SK_ASEGURADO) ;;
  }

  dimension: sk_oficina_emision {
    type: string
    hidden: yes
    sql: TO_HEX(${TABLE}.SK_OFICINA_EMISION) ;;
  }

  dimension: sk_agente {
    type: string
    hidden: yes
    sql: TO_HEX(${TABLE}.SK_AGENTE) ;;
  }

  dimension: sk_promotor {
    type: string
    hidden: yes
    sql: TO_HEX(${TABLE}.SK_PROMOTOR) ;;
  }

  dimension: sk_poliza {
    type: string
    hidden: yes
    sql: TO_HEX(${TABLE}.SK_POLIZA) ;;
  }

  dimension: sk_pago {
    type: string
    hidden: yes
    sql: TO_HEX(${TABLE}.SK_PAGO) ;;
  }

  dimension: sk_vehiculo {
    type: string
    hidden: yes
    sql: TO_HEX(${TABLE}.SK_VEHICULO) ;;
  }

  # ==========================================
  # 2. FECHAS
  # ==========================================

  dimension_group: fch_particion {
    type: time
    timeframes: [raw, date, week, month, quarter, year]
    convert_tz: no
    datatype: date
    sql: ${TABLE}.FCH_PARTICION ;;
  }

  dimension_group: fch_carga_dato {
    type: time
    timeframes: [raw, time, date, week, month, quarter, year]
    sql: ${TABLE}.FCH_CARGA_DATO ;;
  }

  # ==========================================
  # 3. DIMENSIONES REGULARES
  # ==========================================

  dimension: pk_poliza {
    type: string
    sql: ${TABLE}.PK_POLIZA ;;
  }

  dimension: pk_endoso {
    type: string
    sql: ${TABLE}.PK_ENDOSO ;;
  }

  dimension: tipo_cambio_emision {
    type: number
    sql: ${TABLE}.TIPO_CAMBIO_EMISION ;;
  }

  dimension: cod_anul {
    type: string
    sql: ${TABLE}.COD_ANUL ;;
  }

  dimension: renueva_a {
    type: string
    sql: ${TABLE}.RENUEVA_A ;;
  }

  dimension: renovada_por {
    type: string
    sql: ${TABLE}.RENOVADA_POR ;;
  }

  dimension: tipo_campo {
    type: string
    sql: ${TABLE}.TIPO_CAMPO ;;
  }

  dimension: bit_prima_emitida {
    type: number
    sql: ${TABLE}.BIT_PRIMA_EMITIDA ;;
  }

  dimension: bit_prima_pagada {
    type: number
    sql: ${TABLE}.BIT_PRIMA_PAGADA ;;
  }

  dimension: bit_cancelada {
    type: number
    sql: ${TABLE}.BIT_CANCELADA ;;
  }

  # ==========================================
  # 4. DIMENSIONES FINANCIERAS (Moneda)
  # ==========================================

  dimension: imp_prima_neta {
    type: number
    value_format_name: usd
    sql: ${TABLE}.IMP_PRIMA_NETA ;;
  }

  dimension: imp_prima_total {
    type: number
    value_format_name: usd
    sql: ${TABLE}.IMP_PRIMA_TOTAL ;;
  }

  dimension: imp_prima_emitida_mn {
    type: number
    value_format_name: usd
    sql: ${TABLE}.IMP_PRIMA_EMITIDA_MN ;;
  }

  dimension: imp_prima_emitida_me {
    type: number
    value_format_name: usd
    sql: ${TABLE}.IMP_PRIMA_EMITIDA_ME ;;
  }

  dimension: imp_prima_total_mn {
    type: number
    value_format_name: usd
    sql: ${TABLE}.IMP_PRIMA_TOTAL_MN ;;
  }

  dimension: imp_prima_total_me {
    type: number
    value_format_name: usd
    sql: ${TABLE}.IMP_PRIMA_TOTAL_ME ;;
  }

  dimension: imp_derecho_poliza {
    type: number
    value_format_name: usd
    sql: ${TABLE}.IMP_DERECHO_POLIZA ;;
  }

  dimension: imp_derecho_poliza_mn {
    type: number
    value_format_name: usd
    sql: ${TABLE}.IMP_DERECHO_POLIZA_MN ;;
  }

  dimension: imp_derecho_poliza_me {
    type: number
    value_format_name: usd
    sql: ${TABLE}.IMP_DERECHO_POLIZA_ME ;;
  }

  dimension: prima_neta_pesos {
    type: number
    value_format_name: usd
    sql: ${TABLE}.PRIMA_NETA_PESOS ;;
  }

  dimension: prima_total_pesos {
    type: number
    value_format_name: usd
    sql: ${TABLE}.PRIMA_TOTAL_PESOS ;;
  }

  dimension: prima_emitida_pesos {
    type: number
    value_format_name: usd
    sql: ${TABLE}.PRIMA_EMITIDA_PESOS ;;
  }

  # ==========================================
  # 5. MÉTRICAS BASE Y CONSOLIDADAS
  # ==========================================

  measure: count {
    type: count
    label: "Total de Registros"
  }

  measure: prima_neta_emitida {
    type: sum
    value_format_name: usd
    label: "Prima Neta Emitida"
    description: "Suma de IMP_PRIMA_NETA manejando nulos"
    sql: COALESCE(${imp_prima_neta}, 0) ;;
  }

  measure: prima_total_emitida {
    type: sum
    value_format_name: usd
    label: "Prima Total Emitida"
    description: "Suma de IMP_PRIMA_TOTAL manejando nulos"
    sql: COALESCE(${imp_prima_total}, 0) ;;
  }

  measure: total_prima_emitida_mn {
    type: sum
    value_format_name: usd
    label: "Suma Prima Emitida (MN)"
    sql: COALESCE(${imp_prima_emitida_mn}, 0) ;;
  }

  measure: total_prima_total_mn {
    type: sum
    value_format_name: usd
    label: "Suma Prima Total (MN)"
    sql: COALESCE(${imp_prima_total_mn}, 0) ;;
  }

  measure: total_prima_neta_pesos {
    type: sum
    value_format_name: usd
    label: "Total Prima Neta Pesos"
    sql: COALESCE(${prima_neta_pesos}, 0) ;;
  }

  measure: total_prima_total_pesos {
    type: sum
    value_format_name: usd
    label: "Total Prima Total Pesos"
    sql: COALESCE(${prima_total_pesos}, 0) ;;
  }

  measure: total_prima_emitida_pesos {
    type: sum
    value_format_name: usd
    label: "Total Prima Emitida Pesos"
    sql: COALESCE(${prima_emitida_pesos}, 0) ;;
  }

  # ==========================================
  # 6. MÉTRICAS DE TABLERO
  # ==========================================

  # 1. Suma de Prima Total MN para 2025
  measure: prima_total_mn_2025 {
    label: "Prima Total MN 2025"
    type: sum
    value_format_name: usd
    sql: CASE WHEN EXTRACT(YEAR FROM ${fch_particion_raw}) = 2025 THEN COALESCE(${prima_neta_pesos}, 0) ELSE 0 END ;;
  }

  # 2. Suma de Prima Total MN para 2026
  measure: prima_total_mn_2026 {
    label: "Prima Total MN 2026"
    type: sum
    value_format_name: usd
    sql: CASE WHEN EXTRACT(YEAR FROM ${fch_particion_raw}) = 2026 THEN COALESCE(${prima_neta_pesos}, 0) ELSE 0 END ;;
  }

# 1. Suma de Prima Total MN para 2025
  measure: prima_total_neta_2025 {
    label: "Prima Total Neta 2025"
    type: sum
    value_format_name: usd
    sql: CASE WHEN EXTRACT(YEAR FROM ${fch_particion_raw}) = 2025 THEN COALESCE(${imp_prima_total_mn}, 0) ELSE 0 END ;;
  }

  # 2. Suma de Prima Total MN para 2026
  measure: prima_total_neta_2026 {
    label: "Prima Total Neta 2026"
    type: sum
    value_format_name: usd
    sql: CASE WHEN EXTRACT(YEAR FROM ${fch_particion_raw}) = 2026 THEN COALESCE(${imp_prima_total_mn}, 0) ELSE 0 END ;;
  }


  # 3. Métrica del Medidor (Crecimiento YoY)
  measure: pct_resultado_total_mn {
    label: "% Resultado Total MN"
    description: "Crecimiento Prima Total MN 2026 vs 2025"
    type: number
    value_format_name: percent_2
    sql: CASE
           WHEN COALESCE(${prima_total_mn_2025}, 0) <= 0 THEN 1.0
           ELSE SAFE_DIVIDE((${prima_total_mn_2026} - ${prima_total_mn_2025}), ABS(${prima_total_mn_2025}))
         END ;;
  }

  # ==========================================
  # 7. MÉTRICAS DE MES DINÁMICO (ACTUAL / ANTERIOR)
  # ==========================================

  # Suma estricta del mes actual (Oculta)
  measure: prima_neta_mes_actual_estricto {
    type: sum
    hidden: yes
    sql: CASE
           WHEN EXTRACT(YEAR FROM ${fch_particion_raw}) = EXTRACT(YEAR FROM CURRENT_DATE())
            AND EXTRACT(MONTH FROM ${fch_particion_raw}) = EXTRACT(MONTH FROM CURRENT_DATE())
           THEN COALESCE(${imp_prima_neta}, 0)
           ELSE 0
         END ;;
  }

  # Suma estricta del mes anterior (Oculta)
  measure: prima_neta_mes_anterior {
    type: sum
    hidden: yes
    sql: CASE
           WHEN EXTRACT(YEAR FROM ${fch_particion_raw}) = EXTRACT(YEAR FROM DATE_SUB(CURRENT_DATE(), INTERVAL 1 MONTH))
            AND EXTRACT(MONTH FROM ${fch_particion_raw}) = EXTRACT(MONTH FROM DATE_SUB(CURRENT_DATE(), INTERVAL 1 MONTH))
           THEN COALESCE(${imp_prima_neta}, 0)
           ELSE 0
         END ;;
  }

  # La métrica inteligente visible en el tablero
  measure: prima_neta_mes_dinamico {
    label: "Prima Neta (Mes Dinámico)"
    description: "Muestra el mes actual. Si aún no hay datos cargados ($0), muestra automáticamente el mes anterior."
    type: number
    value_format_name: usd_0
    sql: COALESCE(NULLIF(${prima_neta_mes_actual_estricto}, 0), ${prima_neta_mes_anterior}) ;;
  }
}
