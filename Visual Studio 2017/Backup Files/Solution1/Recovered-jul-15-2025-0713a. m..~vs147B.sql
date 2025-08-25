SELECT a.id,
            b.nombre as Tipo_Impacto,
            a.rango_1_15_minutos,
            c.nombre as [1_minutos],
            a.rango_15_30_minutos,
            d.nombre as [15_Minutos],
            a.rango_30_60_minutos,
            e.nombre as [30_Minutos],
            a.rango_1_5_horas,
            f.nombre as [1_Horas],
            a.rango_5_24_horas,
            g.nombre as [5_Horas],
            a.rango_1_2_dias,
            h.nombre as [1_Dias],
            a.mas_2_dias,
            i.nombre as [mayor_2_Dias]
            from Tb_Impacto_Bia a
            JOIN Tb_Impacto b on a.id_impacto = b.id
            JOIN Tb_Nivel_Impacto c on a.rango_1_15_minutos = c.id
            JOIN Tb_Nivel_Impacto d on a.rango_15_30_minutos = d.id
            JOIN Tb_Nivel_Impacto e on a.rango_30_60_minutos = e.id
            JOIN Tb_Nivel_Impacto f on a.rango_1_5_horas = f.id
            JOIN Tb_Nivel_Impacto g on a.rango_5_24_horas = g.id
            JOIN Tb_Nivel_Impacto h on a.rango_1_2_dias = h.id
            JOIN Tb_Nivel_Impacto i on a.mas_2_dias = i.id
            where a.id_operacion = 32