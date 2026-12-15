-- Exibe no mapa público somente código da quadra e datas em que entrou em concluída.
-- A tabela historico_quadras permanece protegida; a função não expõe usuários nem detalhes internos.

create or replace function public.consultar_historico_conclusoes()
returns table (
  codigo text,
  concluida_em timestamptz
)
language sql
stable
security definer
set search_path = ''
as $$
  select q.codigo, h.created_at
  from public.historico_quadras h
  join public.quadras q on q.id = h.quadra_id
  where q.ativa = true
    and h.tipo_evento = 'situacao_alterada'::public.tipo_evento_quadra
    and h.situacao_nova = 'concluida'::public.situacao_quadra
  order by q.codigo, h.created_at;
$$;

revoke all on function public.consultar_historico_conclusoes() from public;
grant execute on function public.consultar_historico_conclusoes() to anon, authenticated;
