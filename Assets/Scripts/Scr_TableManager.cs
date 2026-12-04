using NUnit.Framework;
using System.Collections.Generic;
using UnityEngine;

public class Scr_TableManager : MonoBehaviour
{
    public const float SPACING = 1.4f;

    private List<Vector2> prev_positions = new List<Vector2>();

    public GameObject origin_cell;
    public GameObject number_cell;

    public Sprite[] spr_numbers;

    [System.Serializable]
    public struct Row
    {
        public int[] columns;
    }
    public Row[] rows = new Row[4];

    void Awake()
    {
        for (int x = 0; x < rows.Length; x++)
        {
            if (rows[x].columns == null || rows[x].columns.Length != 4)
            {
                rows[x].columns = new int[4];
            }
        }
    }

    private void Start()
    {
        for (int i = 0; i < 6; i++)
        {
            CreateNumber();
        }
    }

    void CreateNumber()
    {
        int randomX = Random.Range(0, 4);
        int randomY = Random.Range(0, 4);
        int random_number = Random.Range(0, spr_numbers.Length);

        float posX = origin_cell.transform.position.x + (randomX * SPACING);
        float posY = origin_cell.transform.position.y + (randomY * SPACING * -1);

        Vector2 spawn_position = new(posX, posY);

        while (prev_positions.Contains(spawn_position))
        {
            randomX = Random.Range(0, 4);
            randomY = Random.Range(0, 4);

            posX = origin_cell.transform.position.x + (randomX * SPACING);
            posY = origin_cell.transform.position.y + (randomY * SPACING * -1);

            spawn_position = new(posX, posY);
        }

        prev_positions.Add(spawn_position);

        GameObject new_number = Instantiate(number_cell, spawn_position, Quaternion.identity);

        SpriteRenderer number_spr = new_number.GetComponent<SpriteRenderer>();
        number_spr.sprite = spr_numbers[random_number];

        int targetX = randomX;
        int targetY = randomY;
        if (targetX != 0)
        {
            targetX = randomX - 1;
        } else if (targetY!= 0)
        {
            targetY = randomY - 1;
        }
        rows[targetX].columns[targetY] = random_number + 1;
    }

}
